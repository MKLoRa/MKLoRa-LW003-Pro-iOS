//
//  MKAFOtherTypeContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/31.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFOtherTypeContentController.h"

#import "MKAFOtherTypeContentModel.h"

@implementation MKAFOtherTypeContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFOtherTypeContentModel alloc] init];
    }
    return self;
}

@end
