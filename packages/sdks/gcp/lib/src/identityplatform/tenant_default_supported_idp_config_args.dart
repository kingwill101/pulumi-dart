// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_identityplatform_tenant_default_supported_idp_config_tenant_default_supported_idp_config_args_doc}
/// The set of arguments for TenantDefaultSupportedIdpConfig.
/// {@endtemplate}
/// {@macro pulumi_identityplatform_tenant_default_supported_idp_config_tenant_default_supported_idp_config_args_doc}
class const TenantDefaultSupportedIdpConfigArgs({
  /// OAuth client ID
  required final pulumi.Input<String> clientId,

  /// OAuth client secret
  required final pulumi.Input<String> clientSecret,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// If this IDP allows the user to sign in
  final pulumi.Input<bool?>? enabled,

  /// ID of the IDP. Possible values include:
  /// * `apple.com`
  /// * `facebook.com`
  /// * `gc.apple.com`
  /// * `github.com`
  /// * `google.com`
  /// * `linkedin.com`
  /// * `microsoft.com`
  /// * `playgames.google.com`
  /// * `twitter.com`
  /// * `yahoo.com`
  required final pulumi.Input<String> idpId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the tenant where this DefaultSupportedIdpConfig resource exists
  required final pulumi.Input<String> tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': clientSecret,
      'deletionPolicy': ?deletionPolicy,
      'enabled': ?enabled,
      'idpId': idpId,
      'project': ?project,
      'tenant': tenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      idpId: pulumi.decodeInput(map['idpId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tenant: pulumi.decodeInput(map['tenant'], pulumi.decodeString),
    );
  }
}
