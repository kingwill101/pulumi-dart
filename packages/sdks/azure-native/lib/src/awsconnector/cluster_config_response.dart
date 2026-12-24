// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cold_storage_options_response.dart';
import 'open_search_partition_instance_type_enum_value_response.dart';
import 'open_search_warm_partition_instance_type_enum_value_response.dart';
import 'zone_awareness_config_response.dart';

/// Definition of ClusterConfig
class const ClusterConfigResponse({
  /// &lt;p&gt;Container for cold storage configuration options.&lt;/p&gt;
  final pulumi.Input<ColdStorageOptionsResponse?>? coldStorageOptions,

  /// &lt;p&gt;Number of dedicated master nodes in the cluster. This number must be greater than 2 and not 4, otherwise you receive a validation exception.&lt;/p&gt;
  final pulumi.Input<int?>? dedicatedMasterCount,

  /// &lt;p&gt;Indicates whether dedicated master nodes are enabled for the cluster.&lt;code&gt;True&lt;/code&gt; if the cluster will use a dedicated master node.&lt;code&gt;False&lt;/code&gt; if the cluster will not.&lt;/p&gt;
  final pulumi.Input<bool?>? dedicatedMasterEnabled,

  /// &lt;p&gt;OpenSearch Service instance type of the dedicated master nodes in the cluster.&lt;/p&gt;
  final pulumi.Input<OpenSearchPartitionInstanceTypeEnumValueResponse?>?
  dedicatedMasterType,

  /// &lt;p&gt;Number of data nodes in the cluster. This number must be greater than 1, otherwise you receive a validation exception.&lt;/p&gt;
  final pulumi.Input<int?>? instanceCount,

  /// &lt;p&gt;Instance type of data nodes in the cluster.&lt;/p&gt;
  final pulumi.Input<OpenSearchPartitionInstanceTypeEnumValueResponse?>?
  instanceType,

  /// &lt;p&gt;A boolean that indicates whether a multi-AZ domain is turned on with a standby AZ. For more information, see &lt;a href='https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-multiaz.html'&gt;Configuring a multi-AZ domain in Amazon OpenSearch Service&lt;/a&gt;. &lt;/p&gt;
  final pulumi.Input<bool?>? multiAZWithStandbyEnabled,

  /// &lt;p&gt;The number of warm nodes in the cluster.&lt;/p&gt;
  final pulumi.Input<int?>? warmCount,

  /// &lt;p&gt;Whether to enable warm storage for the cluster.&lt;/p&gt;
  final pulumi.Input<bool?>? warmEnabled,

  /// &lt;p&gt;The instance type for the cluster's warm nodes.&lt;/p&gt;
  final pulumi.Input<OpenSearchWarmPartitionInstanceTypeEnumValueResponse?>?
  warmType,

  /// &lt;p&gt;Container for zone awareness configuration options. Only required if &lt;code&gt;ZoneAwarenessEnabled&lt;/code&gt; is &lt;code&gt;true&lt;/code&gt;.&lt;/p&gt;
  final pulumi.Input<ZoneAwarenessConfigResponse?>? zoneAwarenessConfig,

  /// &lt;p&gt;Indicates whether multiple Availability Zones are enabled. For more information, see &lt;a href='https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-multiaz.html'&gt;Configuring a multi-AZ domain in Amazon OpenSearch Service&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<bool?>? zoneAwarenessEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coldStorageOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ColdStorageOptionsResponse,
            Map<String, dynamic>
          >(coldStorageOptions, (value) => value.toMap()),
      'dedicatedMasterCount': ?dedicatedMasterCount,
      'dedicatedMasterEnabled': ?dedicatedMasterEnabled,
      'dedicatedMasterType':
          ?pulumi.Input.mapOptionalInputValue<
            OpenSearchPartitionInstanceTypeEnumValueResponse,
            Map<String, dynamic>
          >(dedicatedMasterType, (value) => value.toMap()),
      'instanceCount': ?instanceCount,
      'instanceType':
          ?pulumi.Input.mapOptionalInputValue<
            OpenSearchPartitionInstanceTypeEnumValueResponse,
            Map<String, dynamic>
          >(instanceType, (value) => value.toMap()),
      'multiAZWithStandbyEnabled': ?multiAZWithStandbyEnabled,
      'warmCount': ?warmCount,
      'warmEnabled': ?warmEnabled,
      'warmType':
          ?pulumi.Input.mapOptionalInputValue<
            OpenSearchWarmPartitionInstanceTypeEnumValueResponse,
            Map<String, dynamic>
          >(warmType, (value) => value.toMap()),
      'zoneAwarenessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneAwarenessConfigResponse,
            Map<String, dynamic>
          >(zoneAwarenessConfig, (value) => value.toMap()),
      'zoneAwarenessEnabled': ?zoneAwarenessEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coldStorageOptions: pulumi.decodeOptionalObjectInput(
        map['coldStorageOptions'],
        ColdStorageOptionsResponse.fromMap,
      ),
      dedicatedMasterCount: pulumi.decodeOptionalInput(
        map['dedicatedMasterCount'],
        pulumi.decodeInt,
      ),
      dedicatedMasterEnabled: pulumi.decodeOptionalInput(
        map['dedicatedMasterEnabled'],
        pulumi.decodeBool,
      ),
      dedicatedMasterType: pulumi.decodeOptionalObjectInput(
        map['dedicatedMasterType'],
        OpenSearchPartitionInstanceTypeEnumValueResponse.fromMap,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeOptionalObjectInput(
        map['instanceType'],
        OpenSearchPartitionInstanceTypeEnumValueResponse.fromMap,
      ),
      multiAZWithStandbyEnabled: pulumi.decodeOptionalInput(
        map['multiAZWithStandbyEnabled'],
        pulumi.decodeBool,
      ),
      warmCount: pulumi.decodeOptionalInput(map['warmCount'], pulumi.decodeInt),
      warmEnabled: pulumi.decodeOptionalInput(
        map['warmEnabled'],
        pulumi.decodeBool,
      ),
      warmType: pulumi.decodeOptionalObjectInput(
        map['warmType'],
        OpenSearchWarmPartitionInstanceTypeEnumValueResponse.fromMap,
      ),
      zoneAwarenessConfig: pulumi.decodeOptionalObjectInput(
        map['zoneAwarenessConfig'],
        ZoneAwarenessConfigResponse.fromMap,
      ),
      zoneAwarenessEnabled: pulumi.decodeOptionalInput(
        map['zoneAwarenessEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
