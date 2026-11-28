//
//  AnyProduct+RevenueCat.swift
//  SwiftfulPurchasingRevenueCat
//
//  Created by Nick Sarno on 9/28/24.
//
import SwiftfulPurchasing
import RevenueCat

extension AnyProduct {

    init(revenueCatProduct product: RevenueCat.StoreProduct) {
        self.init(
            id: product.productIdentifier,
            title: product.localizedTitle,
            subtitle: product.localizedDescription,
            priceString: product.localizedPriceString,
            productDuration: ProductDurationOption(unit: product.subscriptionPeriod?.unit),
            price: product.price,
            currencyCode: product.currencyCode,
            freeTrialPeriod: ProductPeriod(freeTrialDiscount: product.introductoryDiscount)
        )
    }

}

extension ProductPeriod {

    init?(freeTrialDiscount discount: RevenueCat.StoreProductDiscount?) {
        guard let discount, discount.paymentMode == .freeTrial,
              let unit = ProductDurationOption(unit: discount.subscriptionPeriod.unit) else { return nil }
        self.init(value: discount.subscriptionPeriod.value, unit: unit)
    }

}

extension ProductDurationOption {

    init?(unit: RevenueCat.SubscriptionPeriod.Unit?) {
        if let unit {
            switch unit {
            case .day:
                self = .day
            case .week:
                self = .week
            case .month:
                self = .month
            case .year:
                self = .year
            default:
                return nil
            }
        } else {
            return nil
        }
    }

}
