// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_organization_mute_config_args_doc}
/// Arguments for getOrganizationMuteConfig.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_organization_mute_config_args_doc}
class const GetOrganizationMuteConfigArgs({
  required final pulumi.Input<String> muteConfigId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'muteConfigId': muteConfigId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      muteConfigId: pulumi.decodeInput(
        map['muteConfigId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
