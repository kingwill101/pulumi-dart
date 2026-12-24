// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResource.
class const GetResourceResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set to the ID of the parent Resource.
  final String? parentId,
  final String? path,

  /// Set to the path relative to the parent Resource.
  final String? pathPart,
  final String? region,
  final String? restApiId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'parentId': ?parentId,
      'path': ?path,
      'pathPart': ?pathPart,
      'region': ?region,
      'restApiId': ?restApiId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      pathPart: pulumi.decodeOptional(map['pathPart'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeOptional(map['restApiId'], pulumi.decodeString),
    );
  }
}
