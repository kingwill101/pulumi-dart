// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_export_policy_rule.dart';

class const VolumeExportPolicy({
  /// Export rules (up to 5) control NFS volume access.
  /// Structure is documented below.
  required final pulumi.Input<List<VolumeExportPolicyRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<VolumeExportPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeExportPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeExportPolicyRule.fromMap),
      ),
    );
  }
}
