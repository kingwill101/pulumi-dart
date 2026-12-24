// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIdentityProvider.
class const GetIdentityProviderResult({
  /// List of Allowed Tenants when configuring Azure Active Directory login.
  final List<String>? allowedTenants,

  /// OpenID Connect discovery endpoint hostname for AAD or AAD B2C.
  final String? authority,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Client Id of the Application in the external Identity Provider. It is App ID for Facebook login, Client ID for Google login, App ID for Microsoft.
  final String? clientId,

  /// The client library to be used in the developer portal. Only applies to AAD and AAD B2C Identity Provider.
  final String? clientLibrary,

  /// Client secret of the Application in external Identity Provider, used to authenticate login request. For example, it is App Secret for Facebook login, API Key for Google login, Public Key for Microsoft. This property will not be filled on 'GET' operations! Use '/listSecrets' POST request to get the value.
  final String? clientSecret,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Password Reset Policy Name. Only applies to AAD B2C Identity Provider.
  final String? passwordResetPolicyName,

  /// Profile Editing Policy Name. Only applies to AAD B2C Identity Provider.
  final String? profileEditingPolicyName,

  /// Signin Policy Name. Only applies to AAD B2C Identity Provider.
  final String? signinPolicyName,

  /// The TenantId to use instead of Common when logging into Active Directory
  final String? signinTenant,

  /// Signup Policy Name. Only applies to AAD B2C Identity Provider.
  final String? signupPolicyName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedTenants': ?allowedTenants,
      'authority': ?authority,
      'azureApiVersion': ?azureApiVersion,
      'clientId': ?clientId,
      'clientLibrary': ?clientLibrary,
      'clientSecret': ?clientSecret,
      'id': ?id,
      'name': ?name,
      'passwordResetPolicyName': ?passwordResetPolicyName,
      'profileEditingPolicyName': ?profileEditingPolicyName,
      'signinPolicyName': ?signinPolicyName,
      'signinTenant': ?signinTenant,
      'signupPolicyName': ?signupPolicyName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedTenants: pulumi.decodeOptional(
        map['allowedTenants'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authority: pulumi.decodeOptional(map['authority'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      clientLibrary: pulumi.decodeOptional(
        map['clientLibrary'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      passwordResetPolicyName: pulumi.decodeOptional(
        map['passwordResetPolicyName'],
        pulumi.decodeString,
      ),
      profileEditingPolicyName: pulumi.decodeOptional(
        map['profileEditingPolicyName'],
        pulumi.decodeString,
      ),
      signinPolicyName: pulumi.decodeOptional(
        map['signinPolicyName'],
        pulumi.decodeString,
      ),
      signinTenant: pulumi.decodeOptional(
        map['signinTenant'],
        pulumi.decodeString,
      ),
      signupPolicyName: pulumi.decodeOptional(
        map['signupPolicyName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
