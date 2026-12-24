// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_target_criteria_require_target_attributes.dart';

class const ZeroTrustAccessApplicationTargetCriteriaRequire({
  /// Map of target tag keys to values. Values within a key are OR'd.
  final pulumi.Input<Map<String, List<String>>?>? tags,

  /// Hostname selector map. Only the hostname key is supported.
  final pulumi.Input<
    ZeroTrustAccessApplicationTargetCriteriaRequireTargetAttributes?
  >?
  targetAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tags': ?tags,
      'targetAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationTargetCriteriaRequireTargetAttributes,
            Map<String, dynamic>
          >(targetAttributes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      targetAttributes: pulumi.decodeOptionalObjectInput(
        map['targetAttributes'],
        ZeroTrustAccessApplicationTargetCriteriaRequireTargetAttributes.fromMap,
      ),
    );
  }
}
