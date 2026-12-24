// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The disk encryption configuration applied on compute nodes in the pool. Disk encryption configuration is not supported on Linux pool created with Virtual Machine Image or Azure Compute Gallery Image.
class const DiskEncryptionConfigurationResponse({
  /// On Linux pool, only "TemporaryDisk" is supported; on Windows pool, "OsDisk" and "TemporaryDisk" must be specified.
  final pulumi.Input<List<String>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targets': ?targets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
