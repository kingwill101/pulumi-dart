// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FileCacheLustreConfigurationMetadataConfiguration({
  /// Storage capacity of the Lustre MDT (Metadata Target) storage volume in gibibytes (GiB). The only supported value is `2400` GiB.
  required final pulumi.Input<int> storageCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageCapacity': storageCapacity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageCapacity: pulumi.decodeInput(
        map['storageCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
