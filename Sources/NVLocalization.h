// Localization helpers.
// All user-visible strings use English as the key (NSLocalizedString) and are translated
// in Resources/<lang>.lproj/Localizable.strings.
#import <Foundation/Foundation.h>

// Singular/plural pair. Languages without plurals (e.g. Indonesian) map both keys to the same text.
#define NVCount(n, one, many) \
    (((n) == 1) ? [NSString stringWithFormat:NSLocalizedString(one, nil), (int)(n)] \
                : [NSString stringWithFormat:NSLocalizedString(many, nil), (int)(n)])
