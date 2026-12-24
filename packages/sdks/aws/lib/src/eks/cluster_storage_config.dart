// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_storage_config_block_storage.dart';

class const ClusterStorageConfig({
  /// Configuration block with block storage configuration for the cluster. Detailed below.
  final pulumi.Input<ClusterStorageConfigBlockStorage?>? blockStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockStorage':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageConfigBlockStorage,
            Map<String, dynamic>
          >(blockStorage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockStorage: pulumi.decodeOptionalObjectInput(
        map['blockStorage'],
        ClusterStorageConfigBlockStorage.fromMap,
      ),
    );
  }
}
