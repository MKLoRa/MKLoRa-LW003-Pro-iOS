//
//  MKAFUIDContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/28.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFUIDContentController.h"

#import "MKAFUIDContentModel.h"

@implementation MKAFUIDContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFUIDContentModel alloc] init];
    }
    return self;
}

@end
