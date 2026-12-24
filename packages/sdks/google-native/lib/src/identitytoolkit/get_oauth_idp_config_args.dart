// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_identitytoolkit_v2_get_oauth_idp_config_args_doc}
/// Arguments for getOauthIdpConfig.
/// {@endtemplate}
/// {@macro pulumi_identitytoolkit_v2_get_oauth_idp_config_args_doc}
class const GetOauthIdpConfigArgs({
  required final pulumi.Input<String> oauthIdpConfigId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauthIdpConfigId': oauthIdpConfigId,
      'project': ?project,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauthIdpConfigId: pulumi.decodeInput(
        map['oauthIdpConfigId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
