// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_identity_provider_args_doc}
/// The set of arguments for IdentityProvider.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_identity_provider_args_doc}
class const IdentityProviderArgs({
  /// List of Allowed Tenants when configuring Azure Active Directory login.
  final pulumi.Input<List<String>?>? allowedTenants,

  /// OpenID Connect discovery endpoint hostname for AAD or AAD B2C.
  final pulumi.Input<String?>? authority,

  /// Client Id of the Application in the external Identity Provider. It is App ID for Facebook login, Client ID for Google login, App ID for Microsoft.
  required final pulumi.Input<String> clientId,

  /// The client library to be used in the developer portal. Only applies to AAD and AAD B2C Identity Provider.
  final pulumi.Input<String?>? clientLibrary,

  /// Client secret of the Application in external Identity Provider, used to authenticate login request. For example, it is App Secret for Facebook login, API Key for Google login, Public Key for Microsoft. This property will not be filled on 'GET' operations! Use '/listSecrets' POST request to get the value.
  required final pulumi.Input<String> clientSecret,

  /// Identity Provider Type identifier.
  final pulumi.Input<String?>? identityProviderName,

  /// Password Reset Policy Name. Only applies to AAD B2C Identity Provider.
  final pulumi.Input<String?>? passwordResetPolicyName,

  /// Profile Editing Policy Name. Only applies to AAD B2C Identity Provider.
  final pulumi.Input<String?>? profileEditingPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Signin Policy Name. Only applies to AAD B2C Identity Provider.
  final pulumi.Input<String?>? signinPolicyName,

  /// The TenantId to use instead of Common when logging into Active Directory
  final pulumi.Input<String?>? signinTenant,

  /// Signup Policy Name. Only applies to AAD B2C Identity Provider.
  final pulumi.Input<String?>? signupPolicyName,

  /// Identity Provider Type identifier.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedTenants': ?allowedTenants,
      'authority': ?authority,
      'clientId': clientId,
      'clientLibrary': ?clientLibrary,
      'clientSecret': clientSecret,
      'identityProviderName': ?identityProviderName,
      'passwordResetPolicyName': ?passwordResetPolicyName,
      'profileEditingPolicyName': ?profileEditingPolicyName,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'signinPolicyName': ?signinPolicyName,
      'signinTenant': ?signinTenant,
      'signupPolicyName': ?signupPolicyName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedTenants: pulumi.decodeOptionalInput(
        map['allowedTenants'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientLibrary: pulumi.decodeOptionalInput(
        map['clientLibrary'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      identityProviderName: pulumi.decodeOptionalInput(
        map['identityProviderName'],
        pulumi.decodeString,
      ),
      passwordResetPolicyName: pulumi.decodeOptionalInput(
        map['passwordResetPolicyName'],
        pulumi.decodeString,
      ),
      profileEditingPolicyName: pulumi.decodeOptionalInput(
        map['profileEditingPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      signinPolicyName: pulumi.decodeOptionalInput(
        map['signinPolicyName'],
        pulumi.decodeString,
      ),
      signinTenant: pulumi.decodeOptionalInput(
        map['signinTenant'],
        pulumi.decodeString,
      ),
      signupPolicyName: pulumi.decodeOptionalInput(
        map['signupPolicyName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
