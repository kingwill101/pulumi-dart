// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_spanner_v1_get_instance_config_args_doc}
/// Arguments for getInstanceConfig.
/// {@endtemplate}
/// {@macro pulumi_spanner_v1_get_instance_config_args_doc}
class const GetInstanceConfigArgs({
  required final pulumi.Input<String> instanceConfigId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceConfigId': instanceConfigId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceConfigId: pulumi.decodeInput(
        map['instanceConfigId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
