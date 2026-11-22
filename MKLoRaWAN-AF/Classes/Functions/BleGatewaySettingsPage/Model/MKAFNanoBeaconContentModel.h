//
//  MKAFNanoBeaconContentModel.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/7/21.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAFSDKNormalDefines.h"
#import "MKLoRaNanoBeaconContentPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAFNanoBeaconContentModel : NSObject<mk_af_nanoBeaconProtocol, MKLoRaNanoBeaconContentPageProtocol>

/// YES:Report.     NO:Not Reported.
@property (nonatomic, assign)BOOL macAddress;

@property (nonatomic, assign)BOOL rssi;

@property (nonatomic, assign)BOOL timestamp;


@property (nonatomic, assign)BOOL mfgID;

@property (nonatomic, assign)BOOL advType;

@property (nonatomic, assign)BOOL voltage;

@property (nonatomic, assign)BOOL temperature;

@property (nonatomic, assign)BOOL secCnt;

@property (nonatomic, assign)BOOL triggerStatus;


@property (nonatomic, assign)BOOL advertising;

@property (nonatomic, assign)BOOL response;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
