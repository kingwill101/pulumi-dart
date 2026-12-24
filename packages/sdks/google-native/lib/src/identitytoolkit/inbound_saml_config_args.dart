// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_idp_config.dart';
import 'google_cloud_identitytoolkit_admin_v2_sp_config.dart';

/// {@template pulumi_identitytoolkit_v2_inbound_saml_config_args_doc}
/// The set of arguments for InboundSamlConfig.
/// {@endtemplate}
/// {@macro pulumi_identitytoolkit_v2_inbound_saml_config_args_doc}
class const InboundSamlConfigArgs({
  /// The config's display name set by developers.
  final pulumi.Input<String?>? displayName,

  /// True if allows the user to sign in with the provider.
  final pulumi.Input<bool?>? enabled,

  /// The SAML IdP (Identity Provider) configuration when the project acts as the relying party.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2IdpConfig?>? idpConfig,

  /// The id to use for this config.
  final pulumi.Input<String?>? inboundSamlConfigId,

  /// The name of the InboundSamlConfig resource, for example: 'projects/my-awesome-project/inboundSamlConfigs/my-config-id'. Ignored during create requests.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The SAML SP (Service Provider) configuration when the project acts as the relying party to receive and accept an authentication assertion issued by a SAML identity provider.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2SpConfig?>? spConfig,
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'enabled': ?enabled,
      'idpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2IdpConfig,
            Map<String, dynamic>
          >(idpConfig, (value) => value.toMap()),
      'inboundSamlConfigId': ?inboundSamlConfigId,
      'name': ?name,
      'project': ?project,
      'spConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2SpConfig,
            Map<String, dynamic>
          >(spConfig, (value) => value.toMap()),
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      idpConfig: pulumi.decodeOptionalObjectInput(
        map['idpConfig'],
        GoogleCloudIdentitytoolkitAdminV2IdpConfig.fromMap,
      ),
      inboundSamlConfigId: pulumi.decodeOptionalInput(
        map['inboundSamlConfigId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      spConfig: pulumi.decodeOptionalObjectInput(
        map['spConfig'],
        GoogleCloudIdentitytoolkitAdminV2SpConfig.fromMap,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
