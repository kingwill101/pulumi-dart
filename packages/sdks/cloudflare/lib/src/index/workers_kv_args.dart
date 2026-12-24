// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_workers_kv_workers_kv_args_doc}
/// The set of arguments for WorkersKv.
/// {@endtemplate}
/// {@macro pulumi_index_workers_kv_workers_kv_args_doc}
class const WorkersKvArgs({
  /// ID of the Cloudflare account that owns the Workers KV namespaces.
  required final pulumi.Input<String> accountId,

  /// Expires the key at a certain time, measured in number of seconds since the UNIX epoch.
  final pulumi.Input<double?>? expiration,

  /// Number of seconds until the key expires. Must be at least 60. Takes precedence over `expiration` when both are specified.
  final pulumi.Input<double?>? expirationTtl,

  /// A key's name. The name may be at most 512 bytes. All printable, non-whitespace characters are valid. Use percent-encoding to define key names as part of a URL.
  required final pulumi.Input<String> keyName,

  /// Associates arbitrary JSON data with a key/value pair.
  final pulumi.Input<String?>? metadata,

  /// ID of the Workers KV namespace.
  required final pulumi.Input<String> namespaceId,

  /// A byte sequence to be stored, up to 25 MiB in length.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'expiration': ?expiration,
      'expirationTtl': ?expirationTtl,
      'keyName': keyName,
      'metadata': ?metadata,
      'namespaceId': namespaceId,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeNumber,
      ),
      expirationTtl: pulumi.decodeOptionalInput(
        map['expirationTtl'],
        pulumi.decodeNumber,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
