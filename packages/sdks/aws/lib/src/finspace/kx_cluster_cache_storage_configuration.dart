// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxClusterCacheStorageConfiguration({
  /// Size of cache in Gigabytes.
  required final pulumi.Input<int> size,

  /// Type of cache storage. Valid values are `CACHE_1000` (1000 MB/s disk access throughput), `CACHE_250` (250 MB/s disk access throughput), and `CACHE_12` (12 MB/s disk access throughput).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': size, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
