#import "chocolate_momentarius.h"

#import <mach/machine.h>
#import <string.h>
#import <sys/sysctl.h>

// Full upstream entry point (vendored in modules/kernel/momentarius/src/
// momentarius.c). Runs the common setup (proc/self, kern_vm_map, pmap, ANE
// text_pa, IOMobileFramebuffer) and dispatches to the per-CPU path.
extern int exploit_init(const char *flavor);
// Public teardown wrapper: restores target_rw_pte, frees allocations, zeroes
// state and clears gPrimitives.physwritebuf.
extern int exploit_deinit(void);

static BOOL chocolate_momentarius_read_cpu_family(cpu_subtype_t *outFamily)
{
    if (outFamily == NULL) {
        return NO;
    }
    cpu_subtype_t cpuFamily = 0;
    size_t size = sizeof(cpuFamily);
    if (sysctlbyname("hw.cpufamily", &cpuFamily, &size, NULL, 0) != 0) {
        return NO;
    }
    if (size != sizeof(cpuFamily)) {
        return NO;
    }
    *outFamily = cpuFamily;
    return YES;
}

ChocolateMomentariusStatus chocolate_momentarius_init(void)
{
    cpu_subtype_t cpuFamily = 0;
    if (!chocolate_momentarius_read_cpu_family(&cpuFamily)) {
        return ChocolateMomentariusUnsupportedCPU;
    }
    if (cpuFamily != CPUFAMILY_ARM_VORTEX_TEMPEST &&
        cpuFamily != CPUFAMILY_ARM_LIGHTNING_THUNDER) {
        return ChocolateMomentariusUnsupportedCPU;
    }

    // Delegate the full init to upstream.
    int rc = exploit_init("default");
    if (rc != 0) {
        return ChocolateMomentariusInitFailed;
    }
    return ChocolateMomentariusOK;
}

void chocolate_momentarius_deinit(void)
{
    // Delegate to upstream's public teardown wrapper. This performs the real
    // deinit (restores target_rw_pte, frees allocations, zeroes state) and
    // clears gPrimitives.physwritebuf. NOT a no-op.
    (void)exploit_deinit();
}

BOOL chocolate_momentarius_supported_cpu(void)
{
    cpu_subtype_t cpuFamily = 0;
    if (!chocolate_momentarius_read_cpu_family(&cpuFamily)) {
        return NO;
    }
    return (cpuFamily == CPUFAMILY_ARM_VORTEX_TEMPEST || cpuFamily == CPUFAMILY_ARM_LIGHTNING_THUNDER);
}
