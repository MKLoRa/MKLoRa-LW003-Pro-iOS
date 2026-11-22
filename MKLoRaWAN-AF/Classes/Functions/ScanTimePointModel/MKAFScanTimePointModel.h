//
//  MKAFScanTimePointModel.h
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/22.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKAFSDKNormalDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAFScanTimePointModel : NSObject<mk_af_scanTimePointProtocol>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0~5，依次对应00/10/20/30/40/50分
@property (nonatomic, assign)NSInteger minuteGear;

@end

NS_ASSUME_NONNULL_END
