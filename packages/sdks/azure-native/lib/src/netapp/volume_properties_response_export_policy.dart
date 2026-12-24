// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_policy_rule_capacity_pool_volume_response.dart';

/// Set of export policy rules
class const VolumePropertiesResponseExportPolicy({
  /// Export policy rule
  final pulumi.Input<List<ExportPolicyRuleCapacityPoolVolumeResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExportPolicyRuleCapacityPoolVolumeResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ExportPolicyRuleCapacityPoolVolumeResponse,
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
          ExportPolicyRuleCapacityPoolVolumeResponse.fromMap,
        ),
      ),
    );
  }
}
