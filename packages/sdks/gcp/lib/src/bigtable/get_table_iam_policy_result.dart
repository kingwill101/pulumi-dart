// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTableIamPolicy.
class const GetTableIamPolicyResult({
  /// (Computed) The etag of the IAM policy.
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceName,

  /// (Computed) The policy data
  final String? policyData,
  final String? project,
  final String? table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'instanceName': ?instanceName,
      'policyData': ?policyData,
      'project': ?project,
      'table': ?table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceName: pulumi.decodeOptional(
        map['instanceName'],
        pulumi.decodeString,
      ),
      policyData: pulumi.decodeOptional(map['policyData'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      table: pulumi.decodeOptional(map['table'], pulumi.decodeString),
    );
  }
}
