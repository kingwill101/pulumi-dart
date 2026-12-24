// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthorizers.
class const GetAuthorizersResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of Authorizer identifiers.
  final List<String>? ids,
  final String? region,
  final String? restApiId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'ids': ?ids,
      'region': ?region,
      'restApiId': ?restApiId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeOptional(map['restApiId'], pulumi.decodeString),
    );
  }
}
