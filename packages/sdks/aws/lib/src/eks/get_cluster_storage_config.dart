// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_storage_config_block_storage.dart';

class const GetClusterStorageConfig({
  /// Contains block storage configuration for EKS Auto Mode enabled cluster.
  required final pulumi.Input<List<GetClusterStorageConfigBlockStorage>>
  blockStorages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockStorages':
          pulumi.Input.mapInputValue<
            List<GetClusterStorageConfigBlockStorage>,
            List<Map<String, dynamic>>
          >(
            blockStorages,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterStorageConfigBlockStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockStorages: pulumi.decodeInput(
        map['blockStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterStorageConfigBlockStorage.fromMap,
        ),
      ),
    );
  }
}
