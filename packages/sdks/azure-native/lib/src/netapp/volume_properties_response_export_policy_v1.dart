// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_policy_rule_volume_group_response.dart';

/// Set of export policy rules
class const VolumePropertiesResponseExportPolicyV1({
  /// Export policy rule
  final pulumi.Input<List<ExportPolicyRuleVolumeGroupResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExportPolicyRuleVolumeGroupResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ExportPolicyRuleVolumeGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          ExportPolicyRuleVolumeGroupResponse.fromMap,
        ),
      ),
    );
  }
}
