// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_idp_config_response.dart';
import 'google_cloud_identitytoolkit_admin_v2_sp_config_response.dart';

/// Result data returned by getInboundSamlConfig.
class const GetInboundSamlConfigResult({
  /// The config's display name set by developers.
  final String? displayName,

  /// True if allows the user to sign in with the provider.
  final bool? enabled,

  /// The SAML IdP (Identity Provider) configuration when the project acts as the relying party.
  final GoogleCloudIdentitytoolkitAdminV2IdpConfigResponse? idpConfig,

  /// The name of the InboundSamlConfig resource, for example: 'projects/my-awesome-project/inboundSamlConfigs/my-config-id'. Ignored during create requests.
  final String? name,

  /// The SAML SP (Service Provider) configuration when the project acts as the relying party to receive and accept an authentication assertion issued by a SAML identity provider.
  final GoogleCloudIdentitytoolkitAdminV2SpConfigResponse? spConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'enabled': ?enabled,
      'idpConfig': ?idpConfig?.toMap(),
      'name': ?name,
      'spConfig': ?spConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      idpConfig: pulumi.decodeNullableObject(
        map['idpConfig'],
        GoogleCloudIdentitytoolkitAdminV2IdpConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      spConfig: pulumi.decodeNullableObject(
        map['spConfig'],
        GoogleCloudIdentitytoolkitAdminV2SpConfigResponse.fromMap,
      ),
    );
  }
}
