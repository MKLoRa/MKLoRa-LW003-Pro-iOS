//
//  MKAFBeaconContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/26.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFBeaconContentController.h"

#import "MKAFBeaconContentModel.h"

@implementation MKAFBeaconContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFBeaconContentModel alloc] init];
    }
    return self;
}

@end
