// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spaces_key_grant.dart';

/// Result data returned by getSpacesKey.
class const GetSpacesKeyResult({
  /// The access key ID of the Spaces key
  final String? accessKey,

  /// The creation time of the Spaces key
  final String? createdAt,

  /// The list of grants associated with the Spaces key.
  final List<GetSpacesKeyGrant>? grants,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the Spaces key
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'createdAt': ?createdAt,
      'grants': ?switch (grants) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSpacesKeyGrant, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptional(map['accessKey'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      grants: pulumi.decodeOptional(
        map['grants'],
        (value) => pulumi.decodeObjectList(value, GetSpacesKeyGrant.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
