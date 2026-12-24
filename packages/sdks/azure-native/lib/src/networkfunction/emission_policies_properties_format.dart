// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'emission_policy_destination.dart';

/// Emission policy properties.
class const EmissionPoliciesPropertiesFormat({
  /// Emission policy destinations.
  final pulumi.Input<List<EmissionPolicyDestination>?>? emissionDestinations,

  /// Emission format type.
  final pulumi.Input<dynamic>? emissionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emissionDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmissionPolicyDestination>,
            List<Map<String, dynamic>>
          >(
            emissionDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  EmissionPolicyDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'emissionType': ?emissionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emissionDestinations: pulumi.decodeOptionalInput(
        map['emissionDestinations'],
        (value) =>
            pulumi.decodeObjectList(value, EmissionPolicyDestination.fromMap),
      ),
      emissionType: pulumi.decodeOptionalInput(
        map['emissionType'],
        (value) => value,
      ),
    );
  }
}
