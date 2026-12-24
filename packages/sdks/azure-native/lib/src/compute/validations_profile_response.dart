// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'executed_validation_response.dart';
import 'platform_attribute_response.dart';

/// This is the validations profile of a Gallery Image Version.
class const ValidationsProfileResponse({
  final pulumi.Input<List<ExecutedValidationResponse>?>? executedValidations,

  /// This specifies the pub, offer, sku and version of the image version metadata
  final pulumi.Input<List<PlatformAttributeResponse>?>? platformAttributes,

  /// The published time of the image version
  final pulumi.Input<String?>? validationEtag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executedValidations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExecutedValidationResponse>,
            List<Map<String, dynamic>>
          >(
            executedValidations,
            (value) =>
                pulumi.Input.encodeList<
                  ExecutedValidationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlatformAttributeResponse>,
            List<Map<String, dynamic>>
          >(
            platformAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  PlatformAttributeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationEtag': ?validationEtag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executedValidations: pulumi.decodeOptionalInput(
        map['executedValidations'],
        (value) =>
            pulumi.decodeObjectList(value, ExecutedValidationResponse.fromMap),
      ),
      platformAttributes: pulumi.decodeOptionalInput(
        map['platformAttributes'],
        (value) =>
            pulumi.decodeObjectList(value, PlatformAttributeResponse.fromMap),
      ),
      validationEtag: pulumi.decodeOptionalInput(
        map['validationEtag'],
        pulumi.decodeString,
      ),
    );
  }
}
