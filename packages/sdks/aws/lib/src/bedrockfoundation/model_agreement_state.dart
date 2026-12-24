// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_agreement_timeouts.dart';

/// Input properties used for looking up and filtering ModelAgreement resources.
class const ModelAgreementState({
  /// Model ID for the access request.
  final pulumi.Input<String?>? modelId,

  /// Offer token encapsulates information for an offer.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? offerToken,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<ModelAgreementTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelId': ?modelId,
      'offerToken': ?offerToken,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ModelAgreementTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelId: pulumi.decodeOptionalInput(map['modelId'], pulumi.decodeString),
      offerToken: pulumi.decodeOptionalInput(
        map['offerToken'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ModelAgreementTimeouts.fromMap,
      ),
    );
  }
}
