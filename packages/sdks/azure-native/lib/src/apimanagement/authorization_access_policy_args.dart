// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_authorization_access_policy_args_doc}
/// The set of arguments for AuthorizationAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_authorization_access_policy_args_doc}
class const AuthorizationAccessPolicyArgs({
  /// The allowed Azure Active Directory Application IDs
  final pulumi.Input<List<String>?>? appIds,

  /// Identifier of the authorization access policy.
  final pulumi.Input<String?>? authorizationAccessPolicyId,

  /// Identifier of the authorization.
  required final pulumi.Input<String> authorizationId,

  /// Identifier of the authorization provider.
  required final pulumi.Input<String> authorizationProviderId,

  /// The Object Id
  final pulumi.Input<String?>? objectId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// The Tenant Id
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appIds': ?appIds,
      'authorizationAccessPolicyId': ?authorizationAccessPolicyId,
      'authorizationId': authorizationId,
      'authorizationProviderId': authorizationProviderId,
      'objectId': ?objectId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appIds: pulumi.decodeOptionalInput(
        map['appIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorizationAccessPolicyId: pulumi.decodeOptionalInput(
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
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
