//
//  MKAFNanoBeaconContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2026/7/21.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKAFNanoBeaconContentController.h"

#import "MKAFNanoBeaconContentModel.h"

@implementation MKAFNanoBeaconContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFNanoBeaconContentModel alloc] init];
    }
    return self;
}

@end
