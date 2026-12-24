// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection error
class const ConnectionErrorResponse({
  /// Code of the status
  final pulumi.Input<String?>? code,

  /// Resource ETag
  final pulumi.Input<String?>? etag,

  /// Resource id
  required final pulumi.Input<String> id,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// Description of the status
  final pulumi.Input<String?>? message,

  /// Resource name
  required final pulumi.Input<String> name,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'etag': ?etag,
      'id': id,
      'location': ?location,
      'message': ?message,
      'name': name,
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
