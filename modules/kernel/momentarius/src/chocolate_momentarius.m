#import "chocolate_momentarius.h"

#import <sys/sysctl.h>

// Upstream momentarius entry points (vendored in
// Application/Dopamine/Exploits/momentarius/). Declared here to avoid
// pulling the full upstream header surface into the adapter.
extern int momentarius_init_A12(void);
extern int momentarius_init_A13(void);

ChocolateMomentariusStatus chocolate_momentarius_init(void)
{
    cpu_subtype_t cpuFamily = 0;
    size_t size = sizeof(cpuFamily);
    sysctlbyname("hw.cpufamily", &cpuFamily, &size, NULL, 0);

    int rc = -1;
    switch (cpuFamily) {
        case CPUFAMILY_ARM_VORTEX_TEMPEST: /* A12 */ 
            rc = momentarius_init_A12();
            break;
        case CPUFAMILY_ARM_LIGHTNING_THUNDER: /* A13 */ 
            rc = momentarius_init_A13();
            break;
        default:
            return ChocolateMomentariusUnsupportedCPU;
    }

    if (rc != 0) {
        return ChocolateMomentariusInitFailed;
    }
    return ChocolateMomentariusOK;
}

void chocolate_momentarius_deinit(void)
{
    // Upstream momentarius_deinit is static; reset is handled by the caller
    // re-initializing. Kept as a documented no-op adapter boundary.
}

BOOL chocolate_momentarius_supported_cpu(void)
{
    cpu_subtype_t cpuFamily = 0;
    size_t size = sizeof(cpuFamily);
    sysctlbyname("hw.cpufamily", &cpuFamily, &size, NULL, 0);
    return (cpuFamily == CPUFAMILY_ARM_VORTEX_TEMPEST || cpuFamily == CPUFAMILY_ARM_LIGHTNING_THUNDER);
}
