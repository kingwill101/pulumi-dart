// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cfnfeature_additional_configuration.dart';

/// Definition of CFNFeatureConfiguration
class const CFNFeatureConfiguration({
  /// Property additionalConfiguration
  final pulumi.Input<List<CFNFeatureAdditionalConfiguration>?>?
  additionalConfiguration,

  /// Property name
  final pulumi.Input<String?>? name,

  /// Property status
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            List<CFNFeatureAdditionalConfiguration>,
            List<Map<String, dynamic>>
          >(
            additionalConfiguration,
            (value) =>
                pulumi.Input.encodeList<
                  CFNFeatureAdditionalConfiguration,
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
          CFNFeatureAdditionalConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
