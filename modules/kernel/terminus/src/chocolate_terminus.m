#import "chocolate_terminus.h"

#import <string.h>
#import <sys/utsname.h>
#import <sys/sysctl.h>

/// Known-good device/build pairs (device machine identifier + build number).
/// Keep this list in sync with research/terminus/device_profiles and
/// docs/IOS27_COMPATIBILITY.md. Unknown combinations fail before ANE init.
static NSDictionary<NSString *, NSArray<NSString *> *> *ChocolateTerminusTargetMatrix(void)
{
    static NSDictionary *matrix = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        matrix = @{
            // Candidate builds: addresses derived via target_profile.py.
            // 24A437 (iOS 27.0) and 24B119 (iOS 27.2): kernel layout matches
            // 24A446 and 24B156 respectively (byte-identical addresses), but full
            // evidence fields and template validation are NOT yet derived.
            // These are included as candidate profiles only; hardware validation
            // has NOT been performed. krw_init() may fail at runtime.
            @"iPhone12,1": @[@"24A437", @"24B119", @"24B156"],
            @"iPhone12,3": @[@"24B156"],
            @"iPhone12,8": @[@"24A446", @"24B156"],
        };
    });
    return matrix;
}

NSArray<NSString *> *ChocolateTerminusSupportedTargets(void)
{
    NSMutableArray *out = [NSMutableArray array];
    for (NSString *device in ChocolateTerminusTargetMatrix()) {
        for (NSString *build in ChocolateTerminusTargetMatrix()[device]) {
            [out addObject:[NSString stringWithFormat:@"%@ / %@", device, build]];
        }
    }
    return [out copy];
}

BOOL ChocolateTerminusIsSupportedTarget(void)
{
    struct utsname systemInfo;
    memset(&systemInfo, 0, sizeof(systemInfo));
    if (uname(&systemInfo) != 0) {
        return NO;
    }
    NSString *device = [NSString stringWithUTF8String:systemInfo.machine];
    if (device == nil) {
        return NO;
    }

    char buildC[64];
    memset(buildC, 0, sizeof(buildC));
    size_t buildLen = sizeof(buildC) - 1;
    if (sysctlbyname("kern.osversion", buildC, &buildLen, NULL, 0) != 0) {
        return NO;
    }
    NSString *build = [NSString stringWithUTF8String:buildC];
    if (build == nil) {
        return NO;
    }

    NSArray *builds = ChocolateTerminusTargetMatrix()[device];
    return builds != nil && [builds containsObject:build];
}

ChocolateTerminusStatus chocolate_terminus_init(krw_log_block_t _Nullable logger)
{
    if (!ChocolateTerminusIsSupportedTarget()) {
        struct utsname systemInfo;
        memset(&systemInfo, 0, sizeof(systemInfo));
        if (uname(&systemInfo) != 0) {
            return ChocolateTerminusNotSupportedDevice;
        }

        char buildC[64];
        memset(buildC, 0, sizeof(buildC));
        size_t buildLen = sizeof(buildC) - 1;
        sysctlbyname("kern.osversion", buildC, &buildLen, NULL, 0);

        NSString *device = [NSString stringWithUTF8String:systemInfo.machine];
        // Distinguish device vs build for a clearer fail-closed reason.
        NSArray *builds = (device != nil) ? ChocolateTerminusTargetMatrix()[device] : nil;
        if (builds == nil) {
            return ChocolateTerminusNotSupportedDevice;
        }
        return ChocolateTerminusNotSupportedBuild;
    }

    int rc = krw_init(logger);
    if (rc != KRWStatusOK && rc != KRWStatusSlideStaged) {
        return ChocolateTerminusPrimitiveFailed;
    }
    return ChocolateTerminusOK;
}

int chocolate_terminus_deinit(void)
{
    return krw_deinit();
}

BOOL chocolate_terminus_is_ready(void)
{
    return krw_is_ready();
}

KRWInfo chocolate_terminus_info(void)
{
    return krw_info();
}
