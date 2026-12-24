// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_cluster_config_cold_storage_option.dart';
import 'get_domain_cluster_config_node_option.dart';
import 'get_domain_cluster_config_zone_awareness_config.dart';

class const GetDomainClusterConfig({
  /// Configuration block containing cold storage configuration.
  required final pulumi.Input<List<GetDomainClusterConfigColdStorageOption>>
  coldStorageOptions,

  /// Number of dedicated master nodes in the cluster.
  required final pulumi.Input<int> dedicatedMasterCount,

  /// Whether dedicated master nodes are enabled for the cluster.
  required final pulumi.Input<bool> dedicatedMasterEnabled,

  /// Instance type of the dedicated master nodes in the cluster.
  required final pulumi.Input<String> dedicatedMasterType,

  /// Number of instances in the cluster.
  required final pulumi.Input<int> instanceCount,

  /// Instance type of data nodes in the cluster.
  required final pulumi.Input<String> instanceType,

  /// Whether a multi-AZ domain is turned on with a standby AZ.
  required final pulumi.Input<bool> multiAzWithStandbyEnabled,

  /// List of node options for the domain.
  required final pulumi.Input<List<GetDomainClusterConfigNodeOption>>
  nodeOptions,

  /// Number of warm nodes in the cluster.
  required final pulumi.Input<int> warmCount,

  /// Warm storage is enabled.
  final pulumi.Input<bool?>? warmEnabled,

  /// Instance type for the OpenSearch cluster's warm nodes.
  required final pulumi.Input<String> warmType,

  /// Configuration block containing zone awareness settings.
  required final pulumi.Input<List<GetDomainClusterConfigZoneAwarenessConfig>>
  zoneAwarenessConfigs,

  /// Whether zone awareness is enabled.
  required final pulumi.Input<bool> zoneAwarenessEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coldStorageOptions':
          pulumi.Input.mapInputValue<
            List<GetDomainClusterConfigColdStorageOption>,
            List<Map<String, dynamic>>
          >(
            coldStorageOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainClusterConfigColdStorageOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dedicatedMasterCount': dedicatedMasterCount,
      'dedicatedMasterEnabled': dedicatedMasterEnabled,
      'dedicatedMasterType': dedicatedMasterType,
      'instanceCount': instanceCount,
      'instanceType': instanceType,
      'multiAzWithStandbyEnabled': multiAzWithStandbyEnabled,
      'nodeOptions':
          pulumi.Input.mapInputValue<
            List<GetDomainClusterConfigNodeOption>,
            List<Map<String, dynamic>>
          >(
            nodeOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainClusterConfigNodeOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'warmCount': warmCount,
      'warmEnabled': ?warmEnabled,
      'warmType': warmType,
      'zoneAwarenessConfigs':
          pulumi.Input.mapInputValue<
            List<GetDomainClusterConfigZoneAwarenessConfig>,
            List<Map<String, dynamic>>
          >(
            zoneAwarenessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainClusterConfigZoneAwarenessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneAwarenessEnabled': zoneAwarenessEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coldStorageOptions: pulumi.decodeInput(
        map['coldStorageOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainClusterConfigColdStorageOption.fromMap,
        ),
      ),
      dedicatedMasterCount: pulumi.decodeInput(
        map['dedicatedMasterCount'],
        pulumi.decodeInt,
      ),
      dedicatedMasterEnabled: pulumi.decodeInput(
        map['dedicatedMasterEnabled'],
        pulumi.decodeBool,
      ),
      dedicatedMasterType: pulumi.decodeInput(
        map['dedicatedMasterType'],
        pulumi.decodeString,
      ),
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      multiAzWithStandbyEnabled: pulumi.decodeInput(
        map['multiAzWithStandbyEnabled'],
        pulumi.decodeBool,
      ),
      nodeOptions: pulumi.decodeInput(
        map['nodeOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainClusterConfigNodeOption.fromMap,
        ),
      ),
      warmCount: pulumi.decodeInput(map['warmCount'], pulumi.decodeInt),
      warmEnabled: pulumi.decodeOptionalInput(
        map['warmEnabled'],
        pulumi.decodeBool,
      ),
      warmType: pulumi.decodeInput(map['warmType'], pulumi.decodeString),
      zoneAwarenessConfigs: pulumi.decodeInput(
        map['zoneAwarenessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainClusterConfigZoneAwarenessConfig.fromMap,
        ),
      ),
      zoneAwarenessEnabled: pulumi.decodeInput(
        map['zoneAwarenessEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
