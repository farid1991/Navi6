#import "NVShare.h"
#import "NVClient.h"
#import "NVOffline.h"
#import "NVTheme.h"

@interface NVShare () <UIActionSheetDelegate>
@property (nonatomic, copy) NSString *itemID, *title;
@property (nonatomic, strong) UIPopoverController *popover;
@end

static NVShare *sShare;

@implementation NVShare

+ (void)shareItemID:(NSString *)itemID title:(NSString *)title {
    if (!itemID) return;
    if ([NVOffline shared].isOffline) { [[NVOffline shared] showOfflineAlert]; return; }
    NVShare *s = [[NVShare alloc] init];
    s.itemID = itemID; s.title = title;
    sShare = s;
    UIActionSheet *sheet = [[UIActionSheet alloc] initWithTitle:NSLocalizedString(@"Link available for", nil) delegate:s cancelButtonTitle:nil
                                         destructiveButtonTitle:nil otherButtonTitles:nil];
    for (NSString *t in @[NSLocalizedString(@"1 hour", nil), NSLocalizedString(@"1 day", nil), NSLocalizedString(@"7 days", nil), NSLocalizedString(@"30 days", nil), NSLocalizedString(@"No expiration", nil)]) [sheet addButtonWithTitle:t];
    sheet.cancelButtonIndex = [sheet addButtonWithTitle:NSLocalizedString(@"Cancel", nil)];
    [sheet showInView:NVTopViewController().view];
}

- (void)actionSheet:(UIActionSheet *)sheet clickedButtonAtIndex:(NSInteger)i {
    if (i == sheet.cancelButtonIndex) { sShare = nil; return; }
    NSArray *seconds = @[@3600, @86400, @604800, @2592000, @0];
    double secs = [seconds[i] doubleValue];
    NSMutableDictionary *p = [NSMutableDictionary dictionaryWithObject:self.itemID forKey:@"id"];
    if (self.title.length) p[@"description"] = self.title;
    if (secs > 0) p[@"expires"] = @((long long)(([[NSDate date] timeIntervalSince1970] + secs) * 1000));
    [[NVClient shared] request:@"createShare" params:p completion:^(NSDictionary *r, NSError *e) {
        NSString *url = e ? nil : [([NVArray(r[@"shares"][@"share"]) count] ? NVArray(r[@"shares"][@"share"])[0][@"url"] : nil) description];
        if (!url.length) {
            NSString *m = e ? e.localizedDescription : NSLocalizedString(@"The server did not return a link. Is sharing enabled in Navidrome?", nil);
            [[[UIAlertView alloc] initWithTitle:NSLocalizedString(@"Couldn\u2019t create link", nil) message:m delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil] show];
            sShare = nil;
            return;
        }
        [self presentURL:url];
    }];
}

- (void)presentURL:(NSString *)url {
    UIActivityViewController *avc = [[UIActivityViewController alloc] initWithActivityItems:@[[NSURL URLWithString:url]] applicationActivities:nil];
    UIViewController *top = NVTopViewController();
    if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad) {
        self.popover = [[UIPopoverController alloc] initWithContentViewController:avc];
        CGRect b = top.view.bounds;
        [self.popover presentPopoverFromRect:CGRectMake(b.size.width / 2, b.size.height / 2, 1, 1) inView:top.view
                    permittedArrowDirections:UIPopoverArrowDirectionAny animated:YES];
    } else {
        [top presentViewController:avc animated:YES completion:nil];
        sShare = nil;
    }
}

@end
