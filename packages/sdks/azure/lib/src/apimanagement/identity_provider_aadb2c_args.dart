// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_identity_provider_aadb2c_identity_provider_aadb2c_args_doc}
/// The set of arguments for IdentityProviderAadb2c.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_identity_provider_aadb2c_identity_provider_aadb2c_args_doc}
class const IdentityProviderAadb2cArgs({
  /// The allowed AAD tenant, usually your B2C tenant domain.
  required final pulumi.Input<String> allowedTenant,

  /// The Name of the API Management Service where this AAD Identity Provider should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// OpenID Connect discovery endpoint hostname, usually your b2clogin.com domain.
  required final pulumi.Input<String> authority,

  /// Client ID of the Application in your B2C tenant.
  required final pulumi.Input<String> clientId,

  /// The client library to be used in the Azure AD B2C Identity Provider.
  final pulumi.Input<String?>? clientLibrary,

  /// Client secret of the Application in your B2C tenant.
  required final pulumi.Input<String> clientSecret,

  /// Password reset Policy Name.
  final pulumi.Input<String?>? passwordResetPolicy,

  /// Profile editing Policy Name.
  final pulumi.Input<String?>? profileEditingPolicy,

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Signin Policy Name.
  required final pulumi.Input<String> signinPolicy,

  /// The tenant to use instead of Common when logging into Active Directory, usually your B2C tenant domain.
  required final pulumi.Input<String> signinTenant,

  /// Signup Policy Name.
  required final pulumi.Input<String> signupPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedTenant': allowedTenant,
      'apiManagementName': apiManagementName,
      'authority': authority,
      'clientId': clientId,
      'clientLibrary': ?clientLibrary,
      'clientSecret': clientSecret,
      'passwordResetPolicy': ?passwordResetPolicy,
      'profileEditingPolicy': ?profileEditingPolicy,
      'resourceGroupName': resourceGroupName,
      'signinPolicy': signinPolicy,
      'signinTenant': signinTenant,
      'signupPolicy': signupPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedTenant: pulumi.decodeInput(
        map['allowedTenant'],
        pulumi.decodeString,
      ),
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      authority: pulumi.decodeInput(map['authority'], pulumi.decodeString),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientLibrary: pulumi.decodeOptionalInput(
        map['clientLibrary'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      passwordResetPolicy: pulumi.decodeOptionalInput(
        map['passwordResetPolicy'],
        pulumi.decodeString,
      ),
      profileEditingPolicy: pulumi.decodeOptionalInput(
        map['profileEditingPolicy'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      signinPolicy: pulumi.decodeInput(
        map['signinPolicy'],
        pulumi.decodeString,
      ),
      signinTenant: pulumi.decodeInput(
        map['signinTenant'],
        pulumi.decodeString,
      ),
      signupPolicy: pulumi.decodeInput(
        map['signupPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
