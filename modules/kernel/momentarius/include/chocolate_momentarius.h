#ifndef CHOCOLATE_MOMENTARIUS_H
#define CHOCOLATE_MOMENTARIUS_H

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, ChocolateMomentariusStatus) {
    ChocolateMomentariusOK = 0,
    ChocolateMomentariusUnsupportedCPU = -200,
    ChocolateMomentariusInitFailed = -201,
};

/// Initialize the momentarius PPL bypass for the running CPU family.
/// A12 (CPUFAMILY_ARM_VORTEX_TEMPEST) and A13 (CPUFAMILY_ARM_LIGHTNING_THUNDER)
/// are supported. Compatibility with iOS 27 kernel layouts is UNVERIFIED.
FOUNDATION_EXPORT ChocolateMomentariusStatus chocolate_momentarius_init(void);

/// Tear down / reset momentarius state. The upstream implementation is
/// process-global; this resets the shared state.
FOUNDATION_EXPORT void chocolate_momentarius_deinit(void);

/// Returns YES on A12/A13 CPU families.
FOUNDATION_EXPORT BOOL chocolate_momentarius_supported_cpu(void);

NS_ASSUME_NONNULL_END

#endif /* CHOCOLATE_MOMENTARIUS_H */
