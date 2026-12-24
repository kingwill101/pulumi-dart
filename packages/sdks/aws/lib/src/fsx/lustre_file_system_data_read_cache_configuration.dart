// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LustreFileSystemDataReadCacheConfiguration({
  /// Size of the file system's SSD read cache, in gibibytes (GiB). Required when the `sizingMode` is `USER_PROVISIONED`.
  final pulumi.Input<int?>? size,

  /// Sizing mode for the cache. Valid values are `NO_CACHE`, `USER_PROVISIONED`, and `PROPORTIONAL_TO_THROUGHPUT_CAPACITY`.
  required final pulumi.Input<String> sizingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size, 'sizingMode': sizingMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      sizingMode: pulumi.decodeInput(map['sizingMode'], pulumi.decodeString),
    );
  }
}
