// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cfnfeature_additional_configuration_response.dart';

/// Definition of CFNFeatureConfiguration
class const CFNFeatureConfigurationResponse({
  /// Property additionalConfiguration
  final pulumi.Input<List<CFNFeatureAdditionalConfigurationResponse>?>?
  additionalConfiguration,

  /// Property name
  final pulumi.Input<String?>? name,

  /// Property status
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            List<CFNFeatureAdditionalConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            additionalConfiguration,
            (value) =>
                pulumi.Input.encodeList<
                  CFNFeatureAdditionalConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfiguration: pulumi.decodeOptionalInput(
        map['additionalConfiguration'],
        (value) => pulumi.decodeObjectList(
          value,
          CFNFeatureAdditionalConfigurationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
