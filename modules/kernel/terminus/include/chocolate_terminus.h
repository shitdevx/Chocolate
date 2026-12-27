#ifndef CHOCOLATE_TERMINUS_H
#define CHOCOLATE_TERMINUS_H

#import <Foundation/Foundation.h>
#import "terminus_krw.h"

NS_ASSUME_NONNULL_BEGIN

/// Result codes for Chocolate's Terminus adapter. Mirrors KRWStatus where
/// possible but adds Chocolate-specific fail-closed reasons.
typedef NS_ENUM(NSInteger, ChocolateTerminusStatus) {
    ChocolateTerminusOK = 0,
    ChocolateTerminusNotSupportedDevice = -100,
    ChocolateTerminusNotSupportedBuild = -101,
    ChocolateTerminusPrimitiveFailed = -102,
};

/// Supported A13 device/build pairs for the Terminus ANE primitive.
/// Support is tied to an EXACT device + build, never an iOS version alone.
FOUNDATION_EXPORT NSArray<NSString *> *ChocolateTerminusSupportedTargets(void);

/// Returns YES when the running device/build is in the supported matrix.
FOUNDATION_EXPORT BOOL ChocolateTerminusIsSupportedTarget(void);

/// Initializes the Terminus primitive. Fails closed on unknown device/build.
/// On success the krw_* API (see terminus_krw.h) becomes available.
FOUNDATION_EXPORT ChocolateTerminusStatus chocolate_terminus_init(krw_log_block_t _Nullable logger);

/// Tears down the Terminus primitive and restores affected state.
FOUNDATION_EXPORT int chocolate_terminus_deinit(void);

/// Convenience accessors.
FOUNDATION_EXPORT BOOL chocolate_terminus_is_ready(void);
FOUNDATION_EXPORT KRWInfo chocolate_terminus_info(void);

NS_ASSUME_NONNULL_END

#endif /* CHOCOLATE_TERMINUS_H */
