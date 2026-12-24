// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_model_agreement_offers_offer_term_detail_legal_term.dart';
import 'get_model_agreement_offers_offer_term_detail_support_term.dart';
import 'get_model_agreement_offers_offer_term_detail_usage_based_pricing_term.dart';
import 'get_model_agreement_offers_offer_term_detail_validity_term.dart';

class const GetModelAgreementOffersOfferTermDetail({
  /// Details about the legal terms. See `legalTerm`.
  required final pulumi.Input<
    List<GetModelAgreementOffersOfferTermDetailLegalTerm>
  >
  legalTerms,

  /// Details about the support terms. See `supportTerm`.
  required final pulumi.Input<
    List<GetModelAgreementOffersOfferTermDetailSupportTerm>
  >
  supportTerms,

  /// Details about the pricing terms. See `usageBasedPricingTerm`.
  required final pulumi.Input<
    List<GetModelAgreementOffersOfferTermDetailUsageBasedPricingTerm>
  >
  usageBasedPricingTerms,

  /// Details about the validity terms. See `validityTerm`.
  required final pulumi.Input<
    List<GetModelAgreementOffersOfferTermDetailValidityTerm>
  >
  validityTerms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'legalTerms':
          pulumi.Input.mapInputValue<
            List<GetModelAgreementOffersOfferTermDetailLegalTerm>,
            List<Map<String, dynamic>>
          >(
            legalTerms,
            (value) =>
                pulumi.Input.encodeList<
                  GetModelAgreementOffersOfferTermDetailLegalTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportTerms':
          pulumi.Input.mapInputValue<
            List<GetModelAgreementOffersOfferTermDetailSupportTerm>,
            List<Map<String, dynamic>>
          >(
            supportTerms,
            (value) =>
                pulumi.Input.encodeList<
                  GetModelAgreementOffersOfferTermDetailSupportTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageBasedPricingTerms':
          pulumi.Input.mapInputValue<
            List<GetModelAgreementOffersOfferTermDetailUsageBasedPricingTerm>,
            List<Map<String, dynamic>>
          >(
            usageBasedPricingTerms,
            (value) =>
                pulumi.Input.encodeList<
                  GetModelAgreementOffersOfferTermDetailUsageBasedPricingTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validityTerms':
          pulumi.Input.mapInputValue<
            List<GetModelAgreementOffersOfferTermDetailValidityTerm>,
            List<Map<String, dynamic>>
          >(
            validityTerms,
            (value) =>
                pulumi.Input.encodeList<
                  GetModelAgreementOffersOfferTermDetailValidityTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      legalTerms: pulumi.decodeInput(
        map['legalTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetModelAgreementOffersOfferTermDetailLegalTerm.fromMap,
        ),
      ),
      supportTerms: pulumi.decodeInput(
        map['supportTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetModelAgreementOffersOfferTermDetailSupportTerm.fromMap,
        ),
      ),
      usageBasedPricingTerms: pulumi.decodeInput(
        map['usageBasedPricingTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetModelAgreementOffersOfferTermDetailUsageBasedPricingTerm.fromMap,
        ),
      ),
      validityTerms: pulumi.decodeInput(
        map['validityTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetModelAgreementOffersOfferTermDetailValidityTerm.fromMap,
        ),
      ),
    );
  }
}
