// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_workers_kv_get_workers_kv_args_doc}
/// Arguments for getWorkersKv.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_kv_get_workers_kv_args_doc}
class const GetWorkersKvArgs({
  /// ID of the Cloudflare account that owns the Workers KV namespaces.
  required final pulumi.Input<String> accountId,

  /// A key's name. The name may be at most 512 bytes. All printable, non-whitespace characters are valid. Use percent-encoding to define key names as part of a URL.
  required final pulumi.Input<String> keyName,

  /// ID of the Workers KV namespace.
  required final pulumi.Input<String> namespaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'keyName': keyName,
      'namespaceId': namespaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
    );
  }
}
