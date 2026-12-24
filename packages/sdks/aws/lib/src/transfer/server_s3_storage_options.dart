// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerS3StorageOptions({
  /// Whether performance for your Amazon S3 directories is optimized. Valid values are `DISABLED`, `ENABLED`.
  ///
  /// By default, home directory mappings have a `TYPE` of `DIRECTORY`. If you enable this option, you would then need to explicitly set the `HomeDirectoryMapEntry` Type to `FILE` if you want a mapping to have a file target. See [Using logical directories to simplify your Transfer Family directory structures](https://docs.aws.amazon.com/transfer/latest/userguide/logical-dir-mappings.html) for details.
  final pulumi.Input<String?>? directoryListingOptimization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryListingOptimization': ?directoryListingOptimization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryListingOptimization: pulumi.decodeOptionalInput(
        map['directoryListingOptimization'],
        pulumi.decodeString,
      ),
    );
  }
}
