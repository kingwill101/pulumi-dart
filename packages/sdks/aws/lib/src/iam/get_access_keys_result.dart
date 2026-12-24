// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_keys_access_key.dart';

/// Result data returned by getAccessKeys.
class const GetAccessKeysResult({
  /// List of the IAM access keys associated with the specified user. See below.
  final List<GetAccessKeysAccessKey>? accessKeys,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeys': ?switch (accessKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccessKeysAccessKey, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeys: pulumi.decodeOptional(
        map['accessKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccessKeysAccessKey.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      user: pulumi.decodeOptional(map['user'], pulumi.decodeString),
    );
  }
}
