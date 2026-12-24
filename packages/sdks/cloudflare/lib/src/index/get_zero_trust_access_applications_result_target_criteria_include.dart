// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_target_criteria_include_target_attributes.dart';

class const GetZeroTrustAccessApplicationsResultTargetCriteriaInclude({
  /// Map of target tag keys to values. Values within a key are OR'd.
  required final pulumi.Input<Map<String, List<String>>> tags,

  /// Hostname selector map. Only the hostname key is supported.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultTargetCriteriaIncludeTargetAttributes
  >
  targetAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tags': tags,
      'targetAttributes':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultTargetCriteriaIncludeTargetAttributes,
            Map<String, dynamic>
          >(targetAttributes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      targetAttributes: pulumi.decodeObjectInput(
        map['targetAttributes'],
        GetZeroTrustAccessApplicationsResultTargetCriteriaIncludeTargetAttributes
            .fromMap,
      ),
    );
  }
}
