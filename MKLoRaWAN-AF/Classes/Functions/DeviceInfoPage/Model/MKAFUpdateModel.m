//
//  MKAFUpdateModel.m
//  MKLoRaWAN-AF
//
//  Created by aa on 2026/11/22.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKAFUpdateModel.h"

#import "MKAFCentralManager.h"

@implementation MKAFUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKAFCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_af_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKAFCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKAFCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_af_centralDeallocNotification" object:nil];
}

@end
