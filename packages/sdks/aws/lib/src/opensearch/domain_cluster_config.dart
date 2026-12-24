// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cluster_config_cold_storage_options.dart';
import 'domain_cluster_config_node_option.dart';
import 'domain_cluster_config_zone_awareness_config.dart';

class const DomainClusterConfig({
  /// Configuration block containing cold storage configuration. Detailed below.
  final pulumi.Input<DomainClusterConfigColdStorageOptions?>?
  coldStorageOptions,

  /// Number of dedicated main nodes in the cluster.
  final pulumi.Input<int?>? dedicatedMasterCount,

  /// Whether dedicated main nodes are enabled for the cluster.
  final pulumi.Input<bool?>? dedicatedMasterEnabled,

  /// Instance type of the dedicated main nodes in the cluster.
  final pulumi.Input<String?>? dedicatedMasterType,

  /// Number of instances in the cluster.
  final pulumi.Input<int?>? instanceCount,

  /// Instance type of data nodes in the cluster.
  final pulumi.Input<String?>? instanceType,

  /// Whether a multi-AZ domain is turned on with a standby AZ. For more information, see [Configuring a multi-AZ domain in Amazon OpenSearch Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-multiaz.html).
  final pulumi.Input<bool?>? multiAzWithStandbyEnabled,

  /// List of node options for the domain.
  final pulumi.Input<List<DomainClusterConfigNodeOption>?>? nodeOptions,

  /// Number of warm nodes in the cluster. Valid values are between `2` and `150`. `warmCount` can be only and must be set when `warmEnabled` is set to `true`.
  final pulumi.Input<int?>? warmCount,

  /// Whether to enable warm storage.
  final pulumi.Input<bool?>? warmEnabled,

  /// Instance type for the OpenSearch cluster's warm nodes. `warmType` can be only and must be set when `warmEnabled` is set to `true`.
  final pulumi.Input<String?>? warmType,

  /// Configuration block containing zone awareness settings. Detailed below.
  final pulumi.Input<DomainClusterConfigZoneAwarenessConfig?>?
  zoneAwarenessConfig,

  /// Whether zone awareness is enabled, set to `true` for multi-az deployment. To enable awareness with three Availability Zones, the `availabilityZoneCount` within the `zoneAwarenessConfig` must be set to `3`.
  final pulumi.Input<bool?>? zoneAwarenessEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coldStorageOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainClusterConfigColdStorageOptions,
            Map<String, dynamic>
          >(coldStorageOptions, (value) => value.toMap()),
      'dedicatedMasterCount': ?dedicatedMasterCount,
      'dedicatedMasterEnabled': ?dedicatedMasterEnabled,
      'dedicatedMasterType': ?dedicatedMasterType,
      'instanceCount': ?instanceCount,
      'instanceType': ?instanceType,
      'multiAzWithStandbyEnabled': ?multiAzWithStandbyEnabled,
      'nodeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainClusterConfigNodeOption>,
            List<Map<String, dynamic>>
          >(
            nodeOptions,
            (value) =>
                pulumi.Input.encodeList<
                  DomainClusterConfigNodeOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'warmCount': ?warmCount,
      'warmEnabled': ?warmEnabled,
      'warmType': ?warmType,
      'zoneAwarenessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainClusterConfigZoneAwarenessConfig,
            Map<String, dynamic>
          >(zoneAwarenessConfig, (value) => value.toMap()),
      'zoneAwarenessEnabled': ?zoneAwarenessEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coldStorageOptions: pulumi.decodeOptionalObjectInput(
        map['coldStorageOptions'],
        DomainClusterConfigColdStorageOptions.fromMap,
      ),
      dedicatedMasterCount: pulumi.decodeOptionalInput(
        map['dedicatedMasterCount'],
        pulumi.decodeInt,
      ),
      dedicatedMasterEnabled: pulumi.decodeOptionalInput(
        map['dedicatedMasterEnabled'],
        pulumi.decodeBool,
      ),
      dedicatedMasterType: pulumi.decodeOptionalInput(
        map['dedicatedMasterType'],
        pulumi.decodeString,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      multiAzWithStandbyEnabled: pulumi.decodeOptionalInput(
        map['multiAzWithStandbyEnabled'],
        pulumi.decodeBool,
      ),
      nodeOptions: pulumi.decodeOptionalInput(
        map['nodeOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainClusterConfigNodeOption.fromMap,
        ),
      ),
      warmCount: pulumi.decodeOptionalInput(map['warmCount'], pulumi.decodeInt),
      warmEnabled: pulumi.decodeOptionalInput(
        map['warmEnabled'],
        pulumi.decodeBool,
      ),
      warmType: pulumi.decodeOptionalInput(
        map['warmType'],
        pulumi.decodeString,
      ),
      zoneAwarenessConfig: pulumi.decodeOptionalObjectInput(
        map['zoneAwarenessConfig'],
        DomainClusterConfigZoneAwarenessConfig.fromMap,
      ),
      zoneAwarenessEnabled: pulumi.decodeOptionalInput(
        map['zoneAwarenessEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
