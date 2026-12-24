// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkersKv.
class const GetWorkersKvResult({
  /// ID of the Cloudflare account that owns the Workers KV namespaces.
  final String? accountId,

  /// A key's name. The name may be at most 512 bytes. All printable, non-whitespace characters are valid. Use percent-encoding to define key names as part of a URL.
  final String? id,

  /// A key's name. The name may be at most 512 bytes. All printable, non-whitespace characters are valid. Use percent-encoding to define key names as part of a URL.
  final String? keyName,

  /// ID of the Workers KV namespace.
  final String? namespaceId,
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'keyName': ?keyName,
      'namespaceId': ?namespaceId,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptional(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
