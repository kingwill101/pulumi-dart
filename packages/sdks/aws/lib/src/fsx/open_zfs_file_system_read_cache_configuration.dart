// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OpenZfsFileSystemReadCacheConfiguration({
  /// Size of the file system's SSD read cache, in gibibytes (GiB). Required when `sizingMode` is set to `USER_PROVISIONED`. Must not be set when any other `sizingMode` is used.
  final pulumi.Input<int?>? size,

  /// How the provisioned SSD read cache is sized. Valid values are `NO_CACHE`, `USER_PROVISIONED`, and `PROPORTIONAL_TO_THROUGHPUT_CAPACITY`. See the [AWS API documentation](https://docs.aws.amazon.com/fsx/latest/APIReference/API_OpenZFSReadCacheConfiguration.html) for more information.
  final pulumi.Input<String?>? sizingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size, 'sizingMode': ?sizingMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      sizingMode: pulumi.decodeOptionalInput(
        map['sizingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
