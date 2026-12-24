// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_identitytoolkit_v2_get_inbound_saml_config_args_doc}
/// Arguments for getInboundSamlConfig.
/// {@endtemplate}
/// {@macro pulumi_identitytoolkit_v2_get_inbound_saml_config_args_doc}
class const GetInboundSamlConfigArgs({
  required final pulumi.Input<String> inboundSamlConfigId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inboundSamlConfigId': inboundSamlConfigId,
      'project': ?project,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundSamlConfigId: pulumi.decodeInput(
        map['inboundSamlConfigId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
