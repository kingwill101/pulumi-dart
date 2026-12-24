// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSqlResourceSqlRoleAssignment.
class const GetSqlResourceSqlRoleAssignmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The name of the database account.
  final String? name,

  /// The unique identifier for the associated AAD principal in the AAD graph to which access is being granted through this Role Assignment. Tenant ID for the principal is inferred using the tenant associated with the subscription.
  final String? principalId,

  /// The unique identifier for the associated Role Definition.
  final String? roleDefinitionId,

  /// The data plane resource path for which access is being granted through this Role Assignment.
  final String? scope,

  /// The type of Azure resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'principalId': ?principalId,
      'roleDefinitionId': ?roleDefinitionId,
      'scope': ?scope,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptional(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
