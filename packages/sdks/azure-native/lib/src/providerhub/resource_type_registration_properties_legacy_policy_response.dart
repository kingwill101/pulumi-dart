// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'legacy_disallowed_condition_response.dart';

/// The legacy policy.
class const ResourceTypeRegistrationPropertiesLegacyPolicyResponse({
  final pulumi.Input<List<LegacyDisallowedConditionResponse>?>?
  disallowedConditions,
  final pulumi.Input<List<String>?>? disallowedLegacyOperations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disallowedConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LegacyDisallowedConditionResponse>,
            List<Map<String, dynamic>>
          >(
            disallowedConditions,
            (value) =>
                pulumi.Input.encodeList<
                  LegacyDisallowedConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disallowedLegacyOperations': ?disallowedLegacyOperations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disallowedConditions: pulumi.decodeOptionalInput(
        map['disallowedConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          LegacyDisallowedConditionResponse.fromMap,
        ),
      ),
      disallowedLegacyOperations: pulumi.decodeOptionalInput(
        map['disallowedLegacyOperations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
