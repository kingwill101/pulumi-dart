// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bedrockfoundation_get_model_agreement_offers_get_model_agreement_offers_args_doc}
/// Arguments for getModelAgreementOffers.
/// {@endtemplate}
/// {@macro pulumi_bedrockfoundation_get_model_agreement_offers_get_model_agreement_offers_args_doc}
class const GetModelAgreementOffersArgs({
  /// Model ID of the foundation model.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> modelId,

  /// Type of offer associated with the model. Valid values are `ALL` and `PUBLIC`.
  final pulumi.Input<String?>? offerType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelId': modelId,
      'offerType': ?offerType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      offerType: pulumi.decodeOptionalInput(
        map['offerType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
