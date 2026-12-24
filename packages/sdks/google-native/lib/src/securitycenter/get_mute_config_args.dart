// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_mute_config_args_doc}
/// Arguments for getMuteConfig.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_mute_config_args_doc}
class const GetMuteConfigArgs({
  required final pulumi.Input<String> muteConfigId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'muteConfigId': muteConfigId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      muteConfigId: pulumi.decodeInput(
        map['muteConfigId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
