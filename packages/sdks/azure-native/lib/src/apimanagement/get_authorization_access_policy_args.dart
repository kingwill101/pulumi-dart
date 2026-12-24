// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_authorization_access_policy_args_doc}
/// Arguments for getAuthorizationAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_authorization_access_policy_args_doc}
class const GetAuthorizationAccessPolicyArgs({
  /// Identifier of the authorization access policy.
  required final pulumi.Input<String> authorizationAccessPolicyId,

  /// Identifier of the authorization.
  required final pulumi.Input<String> authorizationId,

  /// Identifier of the authorization provider.
  required final pulumi.Input<String> authorizationProviderId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationAccessPolicyId': authorizationAccessPolicyId,
      'authorizationId': authorizationId,
      'authorizationProviderId': authorizationProviderId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationAccessPolicyId: pulumi.decodeInput(
        map['authorizationAccessPolicyId'],
        pulumi.decodeString,
      ),
      authorizationId: pulumi.decodeInput(
        map['authorizationId'],
        pulumi.decodeString,
      ),
      authorizationProviderId: pulumi.decodeInput(
        map['authorizationProviderId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
