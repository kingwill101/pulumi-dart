// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_identitytoolkit_v2_get_default_supported_idp_config_args_doc}
/// Arguments for getDefaultSupportedIdpConfig.
/// {@endtemplate}
/// {@macro pulumi_identitytoolkit_v2_get_default_supported_idp_config_args_doc}
class const GetDefaultSupportedIdpConfigArgs({
  required final pulumi.Input<String> defaultSupportedIdpConfigId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSupportedIdpConfigId': defaultSupportedIdpConfigId,
      'project': ?project,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSupportedIdpConfigId: pulumi.decodeInput(
        map['defaultSupportedIdpConfigId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
