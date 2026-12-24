// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClusterAuth.
class const GetClusterAuthResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// Token to use to authenticate with the cluster.
  final String? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
    );
  }
}
