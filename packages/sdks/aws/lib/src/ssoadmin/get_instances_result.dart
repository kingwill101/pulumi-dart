// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInstances.
class const GetInstancesResult({
  /// Set of ARNs of the SSO Instances.
  final List<String>? arns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of identifiers of the identity stores connected to the SSO Instances.
  final List<String>? identityStoreIds,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'id': ?id,
      'identityStoreIds': ?identityStoreIds,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityStoreIds: pulumi.decodeOptional(
        map['identityStoreIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
