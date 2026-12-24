// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_rule_action_base_blob.dart';
import 'get_policy_rule_action_snapshot.dart';
import 'get_policy_rule_action_version.dart';

class const GetPolicyRuleAction({
  /// A `baseBlob` block as documented below.
  required final pulumi.Input<List<GetPolicyRuleActionBaseBlob>> baseBlobs,

  /// A `snapshot` block as documented below.
  required final pulumi.Input<List<GetPolicyRuleActionSnapshot>> snapshots,

  /// A `version` block as documented below.
  required final pulumi.Input<List<GetPolicyRuleActionVersion>> versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseBlobs':
          pulumi.Input.mapInputValue<
            List<GetPolicyRuleActionBaseBlob>,
            List<Map<String, dynamic>>
          >(
            baseBlobs,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyRuleActionBaseBlob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'snapshots':
          pulumi.Input.mapInputValue<
            List<GetPolicyRuleActionSnapshot>,
            List<Map<String, dynamic>>
          >(
            snapshots,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyRuleActionSnapshot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'versions':
          pulumi.Input.mapInputValue<
            List<GetPolicyRuleActionVersion>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyRuleActionVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseBlobs: pulumi.decodeInput(
        map['baseBlobs'],
        (value) =>
            pulumi.decodeObjectList(value, GetPolicyRuleActionBaseBlob.fromMap),
      ),
      snapshots: pulumi.decodeInput(
        map['snapshots'],
        (value) =>
            pulumi.decodeObjectList(value, GetPolicyRuleActionSnapshot.fromMap),
      ),
      versions: pulumi.decodeInput(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, GetPolicyRuleActionVersion.fromMap),
      ),
    );
  }
}
