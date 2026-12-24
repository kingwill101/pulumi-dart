// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kx_cluster_auto_scaling_configuration.dart';
import 'kx_cluster_cache_storage_configuration.dart';
import 'kx_cluster_capacity_configuration.dart';
import 'kx_cluster_code.dart';
import 'kx_cluster_database.dart';
import 'kx_cluster_savedown_storage_configuration.dart';
import 'kx_cluster_scaling_group_configuration.dart';
import 'kx_cluster_tickerplant_log_configuration.dart';
import 'kx_cluster_vpc_configuration.dart';

/// Input properties used for looking up and filtering KxCluster resources.
class const KxClusterState({
  /// ARN identifier of the KX cluster.
  final pulumi.Input<String?>? arn,

  /// Configuration based on which FinSpace will scale in or scale out nodes in your cluster. See `autoScalingConfiguration` Block.
  final pulumi.Input<KxClusterAutoScalingConfiguration?>?
  autoScalingConfiguration,

  /// Availability zone identifiers for the requested regions. Required when `azMode` is set to SINGLE.
  final pulumi.Input<String?>? availabilityZoneId,

  /// Number of availability zones to assign per cluster. Valid values are `SINGLE` (assigns one availability zone per cluster) and `MULTI` (assigns all the availability zones per cluster).
  final pulumi.Input<String?>? azMode,

  /// Configurations for a read only cache storage associated with a cluster. This cache will be stored as an FSx Lustre that reads from the S3 store. See `cacheStorageConfigurations` Block.
  final pulumi.Input<List<KxClusterCacheStorageConfiguration>?>?
  cacheStorageConfigurations,

  /// Structure for the metadata of a cluster. Includes information like the CPUs needed, memory of instances, and number of instances. See `capacityConfiguration` Block.
  final pulumi.Input<KxClusterCapacityConfiguration?>? capacityConfiguration,

  /// Details of the custom code that you want to use inside a cluster when analyzing data. Consists of the S3 source bucket, location, object version, and the relative path from where the custom code is loaded into the cluster. See `code` Block.
  final pulumi.Input<KxClusterCode?>? code,

  /// List of key-value pairs to make available inside the cluster.
  final pulumi.Input<Map<String, String>?>? commandLineArguments,

  /// Timestamp at which the cluster is created in FinSpace. Value determined as epoch time in seconds. For example, the value for Monday, November 1, 2021 12:00:00 PM UTC is specified as 1635768000.
  final pulumi.Input<String?>? createdTimestamp,

  /// KX database that will be available for querying. See `database` Block.
  final pulumi.Input<List<KxClusterDatabase>?>? databases,

  /// Description of the cluster.
  final pulumi.Input<String?>? description,

  /// Unique identifier for the KX environment.
  final pulumi.Input<String?>? environmentId,

  /// IAM role that defines a set of permissions associated with a cluster. These permissions are assumed when a cluster attempts to access another cluster.
  final pulumi.Input<String?>? executionRole,

  /// Path to Q program that will be run at launch of a cluster. This is a relative path within .zip file that contains the custom code, which will be loaded on the cluster. It must include the file name itself. For example, somedir/init.q.
  final pulumi.Input<String?>? initializationScript,

  /// Last timestamp at which the cluster was updated in FinSpace. Value determined as epoch time in seconds. For example, the value for Monday, November 1, 2021 12:00:00 PM UTC is specified as 1635768000.
  final pulumi.Input<String?>? lastModifiedTimestamp,

  /// Unique name for the cluster that you want to create.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Version of FinSpace Managed kdb to run.
  final pulumi.Input<String?>? releaseLabel,

  /// Size and type of the temporary storage that is used to hold data during the savedown process. This parameter is required when you choose `type` as RDB. All the data written to this storage space is lost when the cluster node is restarted. See `savedownStorageConfiguration` Block.
  final pulumi.Input<KxClusterSavedownStorageConfiguration?>?
  savedownStorageConfiguration,

  /// Structure that stores the configuration details of a scaling group. See `scalingGroupConfiguration` Block.
  final pulumi.Input<KxClusterScalingGroupConfiguration?>?
  scalingGroupConfiguration,

  /// Status of the cluster.
  final pulumi.Input<String?>? status,

  /// Reason for the cluster status.
  final pulumi.Input<String?>? statusReason,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration to store Tickerplant logs. It consists of a list of volumes that will be mounted to your cluster. For the cluster type Tickerplant, the location of the TP volume on the cluster will be available by using the global variable .aws.tp_log_path. See `tickerplantLogConfiguration` Block.
  final pulumi.Input<List<KxClusterTickerplantLogConfiguration>?>?
  tickerplantLogConfigurations,

  /// Type of KDB database. Valid values are `HDB` (Historical Database), `RDB` (Realtime Database, which requires the `savedownStorageConfiguration` parameter), `GATEWAY`, `GP` (general purpose), and `TICKERPLANT`.
  final pulumi.Input<String?>? type,

  /// Configuration details about the network where the Privatelink endpoint of the cluster resides. See `vpcConfiguration` Block.
  ///
  /// The following arguments are optional:
  final pulumi.Input<KxClusterVpcConfiguration?>? vpcConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoScalingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KxClusterAutoScalingConfiguration,
            Map<String, dynamic>
          >(autoScalingConfiguration, (value) => value.toMap()),
      'availabilityZoneId': ?availabilityZoneId,
      'azMode': ?azMode,
      'cacheStorageConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxClusterCacheStorageConfiguration>,
            List<Map<String, dynamic>>
          >(
            cacheStorageConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  KxClusterCacheStorageConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'capacityConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KxClusterCapacityConfiguration,
            Map<String, dynamic>
          >(capacityConfiguration, (value) => value.toMap()),
      'code':
          ?pulumi.Input.mapOptionalInputValue<
            KxClusterCode,
            Map<String, dynamic>
          >(code, (value) => value.toMap()),
      'commandLineArguments': ?commandLineArguments,
      'createdTimestamp': ?createdTimestamp,
      'databases':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxClusterDatabase>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<
                  KxClusterDatabase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'environmentId': ?environmentId,
      'executionRole': ?executionRole,
      'initializationScript': ?initializationScript,
      'lastModifiedTimestamp': ?lastModifiedTimestamp,
      'name': ?name,
      'region': ?region,
      'releaseLabel': ?releaseLabel,
      'savedownStorageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KxClusterSavedownStorageConfiguration,
            Map<String, dynamic>
          >(savedownStorageConfiguration, (value) => value.toMap()),
      'scalingGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KxClusterScalingGroupConfiguration,
            Map<String, dynamic>
          >(scalingGroupConfiguration, (value) => value.toMap()),
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tickerplantLogConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxClusterTickerplantLogConfiguration>,
            List<Map<String, dynamic>>
          >(
            tickerplantLogConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  KxClusterTickerplantLogConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
      'vpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KxClusterVpcConfiguration,
            Map<String, dynamic>
          >(vpcConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoScalingConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoScalingConfiguration'],
        KxClusterAutoScalingConfiguration.fromMap,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      azMode: pulumi.decodeOptionalInput(map['azMode'], pulumi.decodeString),
      cacheStorageConfigurations: pulumi.decodeOptionalInput(
        map['cacheStorageConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          KxClusterCacheStorageConfiguration.fromMap,
        ),
      ),
      capacityConfiguration: pulumi.decodeOptionalObjectInput(
        map['capacityConfiguration'],
        KxClusterCapacityConfiguration.fromMap,
      ),
      code: pulumi.decodeOptionalObjectInput(
        map['code'],
        KxClusterCode.fromMap,
      ),
      commandLineArguments: pulumi.decodeOptionalInput(
        map['commandLineArguments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      databases: pulumi.decodeOptionalInput(
        map['databases'],
        (value) => pulumi.decodeObjectList(value, KxClusterDatabase.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      executionRole: pulumi.decodeOptionalInput(
        map['executionRole'],
        pulumi.decodeString,
      ),
      initializationScript: pulumi.decodeOptionalInput(
        map['initializationScript'],
        pulumi.decodeString,
      ),
      lastModifiedTimestamp: pulumi.decodeOptionalInput(
        map['lastModifiedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      releaseLabel: pulumi.decodeOptionalInput(
        map['releaseLabel'],
        pulumi.decodeString,
      ),
      savedownStorageConfiguration: pulumi.decodeOptionalObjectInput(
        map['savedownStorageConfiguration'],
        KxClusterSavedownStorageConfiguration.fromMap,
      ),
      scalingGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['scalingGroupConfiguration'],
        KxClusterScalingGroupConfiguration.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tickerplantLogConfigurations: pulumi.decodeOptionalInput(
        map['tickerplantLogConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          KxClusterTickerplantLogConfiguration.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpcConfiguration'],
        KxClusterVpcConfiguration.fromMap,
      ),
    );
  }
}
