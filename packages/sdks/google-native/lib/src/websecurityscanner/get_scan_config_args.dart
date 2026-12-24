// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_websecurityscanner_v1_get_scan_config_args_doc}
/// Arguments for getScanConfig.
/// {@endtemplate}
/// {@macro pulumi_websecurityscanner_v1_get_scan_config_args_doc}
class const GetScanConfigArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> scanConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'scanConfigId': scanConfigId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scanConfigId: pulumi.decodeInput(
        map['scanConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
