// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'emission_policy_destination_response.dart';

/// Emission policy properties.
class const EmissionPoliciesPropertiesFormatResponse({
  /// Emission policy destinations.
  final pulumi.Input<List<EmissionPolicyDestinationResponse>?>?
  emissionDestinations,

  /// Emission format type.
  final pulumi.Input<String?>? emissionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emissionDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmissionPolicyDestinationResponse>,
            List<Map<String, dynamic>>
          >(
            emissionDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  EmissionPolicyDestinationResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          EmissionPolicyDestinationResponse.fromMap,
        ),
      ),
      emissionType: pulumi.decodeOptionalInput(
        map['emissionType'],
        pulumi.decodeString,
      ),
    );
  }
}
