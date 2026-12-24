// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tenant_oauth_idp_config_response_type.dart';

/// {@template pulumi_identityplatform_tenant_oauth_idp_config_tenant_oauth_idp_config_args_doc}
/// The set of arguments for TenantOauthIdpConfig.
/// {@endtemplate}
/// {@macro pulumi_identityplatform_tenant_oauth_idp_config_tenant_oauth_idp_config_args_doc}
class const TenantOauthIdpConfigArgs({
  /// The client id of an OAuth client.
  required final pulumi.Input<String> clientId,

  /// The client secret of the OAuth client, to enable OIDC code flow.
  final pulumi.Input<String?>? clientSecret,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Human friendly display name.
  required final pulumi.Input<String> displayName,

  /// If this config allows users to sign in with the provider.
  final pulumi.Input<bool?>? enabled,

  /// For OIDC Idps, the issuer identifier.
  required final pulumi.Input<String> issuer,

  /// The name of the OauthIdpConfig. Must start with `oidc.`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The response type to request for in the OAuth authorization flow.
  /// You can set either idToken or code to true, but not both.
  /// Setting both types to be simultaneously true ({code: true, idToken: true}) is not yet supported.
  /// Structure is documented below.
  final pulumi.Input<TenantOauthIdpConfigResponseType?>? responseType,

  /// The name of the tenant where this OIDC IDP configuration resource exists
  required final pulumi.Input<String> tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'enabled': ?enabled,
      'issuer': issuer,
      'name': ?name,
      'project': ?project,
      'responseType':
          ?pulumi.Input.mapOptionalInputValue<
            TenantOauthIdpConfigResponseType,
            Map<String, dynamic>
          >(responseType, (value) => value.toMap()),
      'tenant': tenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      responseType: pulumi.decodeOptionalObjectInput(
        map['responseType'],
        TenantOauthIdpConfigResponseType.fromMap,
      ),
      tenant: pulumi.decodeInput(map['tenant'], pulumi.decodeString),
    );
  }
}
