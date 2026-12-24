// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_v3_get_uptime_check_config_args_doc}
/// Arguments for getUptimeCheckConfig.
/// {@endtemplate}
/// {@macro pulumi_monitoring_v3_get_uptime_check_config_args_doc}
class const GetUptimeCheckConfigArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> uptimeCheckConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'uptimeCheckConfigId': uptimeCheckConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      uptimeCheckConfigId: pulumi.decodeInput(
        map['uptimeCheckConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
