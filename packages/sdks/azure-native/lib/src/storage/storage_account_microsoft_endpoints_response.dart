// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The URIs that are used to perform a retrieval of a public blob, queue, table, web or dfs object via a microsoft routing endpoint.
class const StorageAccountMicrosoftEndpointsResponse({
  /// Gets the blob endpoint.
  required final pulumi.Input<String> blob,

  /// Gets the dfs endpoint.
  required final pulumi.Input<String> dfs,

  /// Gets the file endpoint.
  required final pulumi.Input<String> file,

  /// Gets the queue endpoint.
  required final pulumi.Input<String> queue,

  /// Gets the table endpoint.
  required final pulumi.Input<String> table,

  /// Gets the web endpoint.
  required final pulumi.Input<String> web,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blob': blob,
      'dfs': dfs,
      'file': file,
      'queue': queue,
      'table': table,
      'web': web,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blob: pulumi.decodeInput(map['blob'], pulumi.decodeString),
      dfs: pulumi.decodeInput(map['dfs'], pulumi.decodeString),
      file: pulumi.decodeInput(map['file'], pulumi.decodeString),
      queue: pulumi.decodeInput(map['queue'], pulumi.decodeString),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      web: pulumi.decodeInput(map['web'], pulumi.decodeString),
    );
  }
}
