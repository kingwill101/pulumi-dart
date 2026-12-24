// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'legacy_disallowed_condition.dart';

/// The legacy policy.
class const ResourceTypeRegistrationPropertiesLegacyPolicy({
  final pulumi.Input<List<LegacyDisallowedCondition>?>? disallowedConditions,
  final pulumi.Input<List<dynamic>?>? disallowedLegacyOperations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disallowedConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LegacyDisallowedCondition>,
            List<Map<String, dynamic>>
          >(
            disallowedConditions,
            (value) =>
                pulumi.Input.encodeList<
                  LegacyDisallowedCondition,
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
        (value) =>
            pulumi.decodeObjectList(value, LegacyDisallowedCondition.fromMap),
      ),
      disallowedLegacyOperations: pulumi.decodeOptionalInput(
        map['disallowedLegacyOperations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
