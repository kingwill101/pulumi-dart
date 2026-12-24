// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_application_target_criteria_exclude.dart';
import 'get_zero_trust_access_application_target_criteria_include.dart';
import 'get_zero_trust_access_application_target_criteria_require.dart';

class const GetZeroTrustAccessApplicationTargetCriteria({
  /// Target is excluded when any selector in this rule matches.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationTargetCriteriaExclude
  >
  exclude,

  /// Target matches when any selector in this rule matches.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationTargetCriteriaInclude
  >
  include,

  /// The port that the targets use for the chosen communication protocol. A port cannot be assigned to multiple protocols.
  required final pulumi.Input<int> port,

  /// The communication protocol your application secures.
  /// Available values: "SSH", "RDP".
  required final pulumi.Input<String> protocol,

  /// Target matches only when every selector in this rule matches.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationTargetCriteriaRequire
  >
  require,

  /// Deprecated: use include.target_attributes for hostname selectors and rule tags for tag-based matching. New or changed maps may contain only hostname. The API accepts unchanged legacy maps on update, including non-hostname keys.
  required final pulumi.Input<Map<String, List<String>>> targetAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclude':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationTargetCriteriaExclude,
            Map<String, dynamic>
          >(exclude, (value) => value.toMap()),
      'include':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationTargetCriteriaInclude,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
      'port': port,
      'protocol': protocol,
      'require':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationTargetCriteriaRequire,
            Map<String, dynamic>
          >(require, (value) => value.toMap()),
      'targetAttributes': targetAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclude: pulumi.decodeObjectInput(
        map['exclude'],
        GetZeroTrustAccessApplicationTargetCriteriaExclude.fromMap,
      ),
      include: pulumi.decodeObjectInput(
        map['include'],
        GetZeroTrustAccessApplicationTargetCriteriaInclude.fromMap,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      require: pulumi.decodeObjectInput(
        map['require'],
        GetZeroTrustAccessApplicationTargetCriteriaRequire.fromMap,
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
