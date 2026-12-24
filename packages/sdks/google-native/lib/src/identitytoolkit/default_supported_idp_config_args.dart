// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_apple_sign_in_config.dart';

/// {@template pulumi_identitytoolkit_v2_default_supported_idp_config_args_doc}
/// The set of arguments for DefaultSupportedIdpConfig.
/// {@endtemplate}
/// {@macro pulumi_identitytoolkit_v2_default_supported_idp_config_args_doc}
class const DefaultSupportedIdpConfigArgs({
  /// Additional config for Apple-based projects.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2AppleSignInConfig?>?
  appleSignInConfig,

  /// OAuth client ID.
  final pulumi.Input<String?>? clientId,

  /// OAuth client secret.
  final pulumi.Input<String?>? clientSecret,

  /// True if allows the user to sign in with the provider.
  final pulumi.Input<bool?>? enabled,

  /// The id of the Idp to create a config for. Call ListDefaultSupportedIdps for list of all default supported Idps.
  final pulumi.Input<String?>? idpId,

  /// The name of the DefaultSupportedIdpConfig resource, for example: "projects/my-awesome-project/defaultSupportedIdpConfigs/google.com"
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appleSignInConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2AppleSignInConfig,
            Map<String, dynamic>
          >(appleSignInConfig, (value) => value.toMap()),
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'enabled': ?enabled,
      'idpId': ?idpId,
      'name': ?name,
      'project': ?project,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appleSignInConfig: pulumi.decodeOptionalObjectInput(
        map['appleSignInConfig'],
        GoogleCloudIdentitytoolkitAdminV2AppleSignInConfig.fromMap,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      idpId: pulumi.decodeOptionalInput(map['idpId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
