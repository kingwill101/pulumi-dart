// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_model_agreement_offers_offer_term_detail_usage_based_pricing_term_rate_card.dart';

class const GetModelAgreementOffersOfferTermDetailUsageBasedPricingTerm({
  /// Details about a usage price for each dimension. See `rateCard`.
  required final pulumi.Input<
    List<GetModelAgreementOffersOfferTermDetailUsageBasedPricingTermRateCard>
  >
  rateCards,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rateCards':
          pulumi.Input.mapInputValue<
            List<
              GetModelAgreementOffersOfferTermDetailUsageBasedPricingTermRateCard
            >,
            List<Map<String, dynamic>>
          >(
            rateCards,
            (value) =>
                pulumi.Input.encodeList<
                  GetModelAgreementOffersOfferTermDetailUsageBasedPricingTermRateCard,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rateCards: pulumi.decodeInput(
        map['rateCards'],
        (value) => pulumi.decodeObjectList(
          value,
          GetModelAgreementOffersOfferTermDetailUsageBasedPricingTermRateCard
              .fromMap,
        ),
      ),
    );
  }
}
