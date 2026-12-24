// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_target_criteria_exclude.dart';
import 'get_zero_trust_access_applications_result_target_criteria_include.dart';
import 'get_zero_trust_access_applications_result_target_criteria_require.dart';

class const GetZeroTrustAccessApplicationsResultTargetCriteria({
  /// Target is excluded when any selector in this rule matches.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultTargetCriteriaExclude
  >
  exclude,

  /// Target matches when any selector in this rule matches.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultTargetCriteriaInclude
  >
  include,

  /// The port that the targets use for the chosen communication protocol. A port cannot be assigned to multiple protocols.
  required final pulumi.Input<int> port,

  /// The communication protocol your application secures.
  /// Available values: "SSH", "RDP".
  required final pulumi.Input<String> protocol,

  /// Target matches only when every selector in this rule matches.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultTargetCriteriaRequire
  >
  require,

  /// Deprecated: use include.target_attributes for hostname selectors and rule tags for tag-based matching. New or changed maps may contain only hostname. The API accepts unchanged legacy maps on update, including non-hostname keys.
  required final pulumi.Input<Map<String, List<String>>> targetAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclude':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultTargetCriteriaExclude,
            Map<String, dynamic>
          >(exclude, (value) => value.toMap()),
      'include':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultTargetCriteriaInclude,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
      'port': port,
      'protocol': protocol,
      'require':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultTargetCriteriaRequire,
            Map<String, dynamic>
          >(require, (value) => value.toMap()),
      'targetAttributes': targetAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclude: pulumi.decodeObjectInput(
        map['exclude'],
        GetZeroTrustAccessApplicationsResultTargetCriteriaExclude.fromMap,
      ),
      include: pulumi.decodeObjectInput(
        map['include'],
        GetZeroTrustAccessApplicationsResultTargetCriteriaInclude.fromMap,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      require: pulumi.decodeObjectInput(
        map['require'],
        GetZeroTrustAccessApplicationsResultTargetCriteriaRequire.fromMap,
      ),
      targetAttributes: pulumi.decodeInput(
        map['targetAttributes'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
