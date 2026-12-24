// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_key_multi_region_configuration_primary_key.dart';
import 'get_key_multi_region_configuration_replica_key.dart';

class const GetKeyMultiRegionConfiguration({
  /// Whether the KMS key is a `PRIMARY` or `REPLICA` key.
  required final pulumi.Input<String> multiRegionKeyType,

  /// Key ARN and Region of the primary key. This is the current KMS key if it is the primary key. See `multi_region_configuration.primary_key` Block below.
  required final pulumi.Input<List<GetKeyMultiRegionConfigurationPrimaryKey>>
  primaryKeys,

  /// Key ARNs and Regions of all replica keys. Includes the current KMS key if it is a replica key. See `multi_region_configuration.replica_keys` Block below.
  required final pulumi.Input<List<GetKeyMultiRegionConfigurationReplicaKey>>
  replicaKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiRegionKeyType': multiRegionKeyType,
      'primaryKeys':
          pulumi.Input.mapInputValue<
            List<GetKeyMultiRegionConfigurationPrimaryKey>,
            List<Map<String, dynamic>>
          >(
            primaryKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetKeyMultiRegionConfigurationPrimaryKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaKeys':
          pulumi.Input.mapInputValue<
            List<GetKeyMultiRegionConfigurationReplicaKey>,
            List<Map<String, dynamic>>
          >(
            replicaKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetKeyMultiRegionConfigurationReplicaKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiRegionKeyType: pulumi.decodeInput(
        map['multiRegionKeyType'],
        pulumi.decodeString,
      ),
      primaryKeys: pulumi.decodeInput(
        map['primaryKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKeyMultiRegionConfigurationPrimaryKey.fromMap,
        ),
      ),
      replicaKeys: pulumi.decodeInput(
        map['replicaKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKeyMultiRegionConfigurationReplicaKey.fromMap,
        ),
      ),
    );
  }
}
