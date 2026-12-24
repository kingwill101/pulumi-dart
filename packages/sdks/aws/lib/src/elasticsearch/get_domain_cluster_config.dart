// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_cluster_config_cold_storage_option.dart';
import 'get_domain_cluster_config_zone_awareness_config.dart';

class const GetDomainClusterConfig({
  /// Configuration block containing cold storage configuration.
  required final pulumi.Input<List<GetDomainClusterConfigColdStorageOption>>
  coldStorageOptions,

  /// Number of dedicated master nodes in the cluster.
  required final pulumi.Input<int> dedicatedMasterCount,

  /// Indicates whether dedicated master nodes are enabled for the cluster.
  required final pulumi.Input<bool> dedicatedMasterEnabled,

  /// Instance type of the dedicated master nodes in the cluster.
  required final pulumi.Input<String> dedicatedMasterType,

  /// Number of instances in the cluster.
  required final pulumi.Input<int> instanceCount,

  /// Instance type of data nodes in the cluster.
  required final pulumi.Input<String> instanceType,

  /// The number of warm nodes in the cluster.
  required final pulumi.Input<int> warmCount,

  /// Warm storage is enabled.
  required final pulumi.Input<bool> warmEnabled,

  /// The instance type for the Elasticsearch cluster's warm nodes.
  required final pulumi.Input<String> warmType,

  /// Configuration block containing zone awareness settings.
  required final pulumi.Input<List<GetDomainClusterConfigZoneAwarenessConfig>>
  zoneAwarenessConfigs,

  /// Indicates whether zone awareness is enabled.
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
      'warmCount': warmCount,
      'warmEnabled': warmEnabled,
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
      warmCount: pulumi.decodeInput(map['warmCount'], pulumi.decodeInt),
      warmEnabled: pulumi.decodeInput(map['warmEnabled'], pulumi.decodeBool),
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
