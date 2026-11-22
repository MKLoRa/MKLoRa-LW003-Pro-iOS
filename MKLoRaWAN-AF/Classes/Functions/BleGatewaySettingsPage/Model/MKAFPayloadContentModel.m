//
//  MKAFPayloadContentModel.m
//  MKLoRaWAN-AF
//

#import "MKAFPayloadContentModel.h"

#import "MKLoRaBeaconContentController.h"
#import "MKLoRaBXPAccContentController.h"
#import "MKLoRaBXPBeaconContentController.h"
#import "MKLoRaBXPButtonContentController.h"
#import "MKLoRaBXPInfoContentController.h"
#import "MKLoRaBXPTagContentController.h"
#import "MKLoRaBXPTHContentController.h"
#import "MKLoRaPirContentController.h"
#import "MKLoRaTofContentController.h"
#import "MKLoRaNanoBeaconContentController.h"
#import "MKLoRaOtherTypeContentController.h"
#import "MKLoRaTLMContentController.h"
#import "MKLoRaUIDContentController.h"
#import "MKLoRaURLContentController.h"

#import "MKAFBeaconContentModel.h"
#import "MKAFBXPAccContentModel.h"
#import "MKAFBXPBeaconContentModel.h"
#import "MKAFBXPButtonContentModel.h"
#import "MKAFBXPInfoContentModel.h"
#import "MKAFBXPTagContentModel.h"
#import "MKAFBXPTHContentModel.h"
#import "MKAFPirContentModel.h"
#import "MKAFTofContentModel.h"
#import "MKAFNanoBeaconContentModel.h"
#import "MKAFOtherTypeContentModel.h"
#import "MKAFTLMContentModel.h"
#import "MKAFUIDContentModel.h"
#import "MKAFURLContentModel.h"

#import "MKAFConnectModel.h"

@implementation MKAFPayloadContentModel

- (UIViewController *)beaconContentViewController {
    MKLoRaBeaconContentController *vc = [[MKLoRaBeaconContentController alloc] init];
    vc.protocol = [[MKAFBeaconContentModel alloc] init];
    return vc;
}

- (UIViewController *)uidContentViewController {
    MKLoRaUIDContentController *vc = [[MKLoRaUIDContentController alloc] init];
    vc.protocol = [[MKAFUIDContentModel alloc] init];
    return vc;
}

- (UIViewController *)urlContentViewController {
    MKLoRaURLContentController *vc = [[MKLoRaURLContentController alloc] init];
    vc.protocol = [[MKAFURLContentModel alloc] init];
    return vc;
}

- (UIViewController *)tlmContentViewController {
    MKLoRaTLMContentController *vc = [[MKLoRaTLMContentController alloc] init];
    vc.protocol = [[MKAFTLMContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpBeaconContentViewController {
    MKLoRaBXPBeaconContentController *vc = [[MKLoRaBXPBeaconContentController alloc] init];
    vc.protocol = [[MKAFBXPBeaconContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpInfoContentViewController {
    MKLoRaBXPInfoContentController *vc = [[MKLoRaBXPInfoContentController alloc] init];
    vc.protocol = [[MKAFBXPInfoContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpAccContentViewController {
    MKLoRaBXPAccContentController *vc = [[MKLoRaBXPAccContentController alloc] init];
    vc.protocol = [[MKAFBXPAccContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpTHContentViewController {
    MKLoRaBXPTHContentController *vc = [[MKLoRaBXPTHContentController alloc] init];
    vc.protocol = [[MKAFBXPTHContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpButtonContentViewController {
    MKLoRaBXPButtonContentController *vc = [[MKLoRaBXPButtonContentController alloc] init];
    vc.protocol = [[MKAFBXPButtonContentModel alloc] init];
    return vc;
}

- (UIViewController *)bxpTagContentViewController {
    MKLoRaBXPTagContentController *vc = [[MKLoRaBXPTagContentController alloc] init];
    vc.protocol = [[MKAFBXPTagContentModel alloc] init];
    return vc;
}

- (UIViewController *)otherContentViewController {
    MKLoRaOtherTypeContentController *vc = [[MKLoRaOtherTypeContentController alloc] init];
    vc.protocol = [[MKAFOtherTypeContentModel alloc] init];
    return vc;
}

- (UIViewController *)tofContentViewController {
    MKLoRaTofContentController *vc = [[MKLoRaTofContentController alloc] init];
    vc.protocol = [[MKAFTofContentModel alloc] init];
    return vc;
}

- (UIViewController *)pirContentViewController {
    MKLoRaPirContentController *vc = [[MKLoRaPirContentController alloc] init];
    vc.protocol = [[MKAFPirContentModel alloc] init];
    return vc;
}

- (UIViewController *)nanoBeaconContentViewController {
    MKLoRaNanoBeaconContentController *vc = [[MKLoRaNanoBeaconContentController alloc] init];
    vc.protocol = [[MKAFNanoBeaconContentModel alloc] init];
    return vc;
}

- (BOOL)payloadContentPageShowNanoBeacon {
    return [MKAFConnectModel shared].isV103Later;
}

@end
