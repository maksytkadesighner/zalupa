#import <Foundation/Foundation.h>

// Окно "Низкий заряд" в SpringBoard — это SBLowPowerAlertItem.

// 1) Говорим SpringBoard игнорировать изменения уровня заряда для этого алерта
%hook SBLowPowerAlertItem
+ (BOOL)_shouldIgnoreChangeToBatteryLevel:(unsigned)level {
    return YES;
}
%end

// 2) Страховка: не даём контроллеру показать этот алерт
%hook SBAlertItemsController
- (void)activateAlertItem:(id)item {
    if ([item isKindOfClass:%c(SBLowPowerAlertItem)]) return;
    %orig;
}
- (void)activateAlertItem:(id)item animated:(BOOL)animated {
    if ([item isKindOfClass:%c(SBLowPowerAlertItem)]) return;
    %orig;
}
%end
