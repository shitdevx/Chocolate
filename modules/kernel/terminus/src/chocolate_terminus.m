#import "chocolate_terminus.h"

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
            @"iPhone12,1": @[@"24B156"],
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
    uname(&systemInfo);
    NSString *device = [NSString stringWithUTF8String:systemInfo.machine];

    char buildC[64];
    size_t buildLen = sizeof(buildC) - 1;
    sysctlbyname("kern.osversion", buildC, &buildLen, NULL, 0);
    NSString *build = [NSString stringWithUTF8String:buildC];

    NSArray *builds = ChocolateTerminusTargetMatrix()[device];
    return builds != nil && [builds containsObject:build];
}

ChocolateTerminusStatus chocolate_terminus_init(krw_log_block_t _Nullable logger)
{
    if (!ChocolateTerminusIsSupportedTarget()) {
        struct utsname systemInfo;
        uname(&systemInfo);
        char buildC[64];
        size_t buildLen = sizeof(buildC) - 1;
        sysctlbyname("kern.osversion", buildC, &buildLen, NULL, 0);

        // Distinguish device vs build for a clearer fail-closed reason.
        NSArray *builds = ChocolateTerminusTargetMatrix()[[NSString stringWithUTF8String:systemInfo.machine]];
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
