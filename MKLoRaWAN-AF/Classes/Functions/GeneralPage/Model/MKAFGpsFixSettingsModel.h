//
//  MKAFGpsFixSettingsModel.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/3/17.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "Pages/GpsFixSettingsPage/Protocol/MKLoRaGpsFixSettingsPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAFGpsFixSettingsModel : NSObject<MKLoRaGpsFixSettingsPageProtocol>

/*
 0：No Report
 1：Periodic Report
 2：Timing Report
 3：Motion Report
 4:Report with BLE Payload
 */
@property (nonatomic, assign)NSInteger strategy;

@property (nonatomic, copy)NSString *timeout;

@property (nonatomic, copy)NSString *pdop;

@property (nonatomic, assign)BOOL gpsExtremeMode;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
