// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_config_compute_config.dart';

/// {@template pulumi_dms_replication_config_replication_config_args_doc}
/// The set of arguments for ReplicationConfig.
/// {@endtemplate}
/// {@macro pulumi_dms_replication_config_replication_config_args_doc}
class const ReplicationConfigArgs({
  /// Configuration block for provisioning an DMS Serverless replication.
  required final pulumi.Input<ReplicationConfigComputeConfig> computeConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier that you want to use to create the config.
  required final pulumi.Input<String> replicationConfigIdentifier,

  /// An escaped JSON string that are used to provision this replication configuration. For example, [Change processing tuning settings](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TaskSettings.ChangeProcessingTuning.html)
  final pulumi.Input<String?>? replicationSettings,

  /// The migration type. Can be one of `full-load | cdc | full-load-and-cdc`.
  required final pulumi.Input<String> replicationType,

  /// Unique value or name that you set for a given resource that can be used to construct an ARN for that resource. For more information, see [Fine-grained access control using resource names and tags](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Security.html#CHAP_Security.FineGrainedAccess)
  final pulumi.Input<String?>? resourceIdentifier,

  /// ARN string that uniquely identifies the source endpoint.
  required final pulumi.Input<String> sourceEndpointArn,

  /// Whether to run or stop the serverless replication, default is false.
  final pulumi.Input<bool?>? startReplication,

  /// JSON settings for specifying supplemental data. For more information see [Specifying supplemental data for task settings](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.TaskData.html)
  final pulumi.Input<String?>? supplementalSettings,

  /// An escaped JSON string that contains the table mappings. For information on table mapping see [Using Table Mapping with an AWS Database Migration Service Task to Select and Filter Data](http://docs.aws.amazon.com/dms/latest/userguide/CHAP_Tasks.CustomizingTasks.TableMapping.html)
  required final pulumi.Input<String> tableMappings,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARN string that uniquely identifies the target endpoint.
  required final pulumi.Input<String> targetEndpointArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeConfig':
          pulumi.Input.mapInputValue<
            ReplicationConfigComputeConfig,
            Map<String, dynamic>
          >(computeConfig, (value) => value.toMap()),
      'region': ?region,
      'replicationConfigIdentifier': replicationConfigIdentifier,
      'replicationSettings': ?replicationSettings,
      'replicationType': replicationType,
      'resourceIdentifier': ?resourceIdentifier,
      'sourceEndpointArn': sourceEndpointArn,
      'startReplication': ?startReplication,
      'supplementalSettings': ?supplementalSettings,
      'tableMappings': tableMappings,
      'tags': ?tags,
      'targetEndpointArn': targetEndpointArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeConfig: pulumi.decodeObjectInput(
        map['computeConfig'],
        ReplicationConfigComputeConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationConfigIdentifier: pulumi.decodeInput(
        map['replicationConfigIdentifier'],
        pulumi.decodeString,
      ),
      replicationSettings: pulumi.decodeOptionalInput(
        map['replicationSettings'],
        pulumi.decodeString,
      ),
      replicationType: pulumi.decodeInput(
        map['replicationType'],
        pulumi.decodeString,
      ),
      resourceIdentifier: pulumi.decodeOptionalInput(
        map['resourceIdentifier'],
        pulumi.decodeString,
      ),
      sourceEndpointArn: pulumi.decodeInput(
        map['sourceEndpointArn'],
        pulumi.decodeString,
      ),
      startReplication: pulumi.decodeOptionalInput(
        map['startReplication'],
        pulumi.decodeBool,
      ),
      supplementalSettings: pulumi.decodeOptionalInput(
        map['supplementalSettings'],
        pulumi.decodeString,
      ),
      tableMappings: pulumi.decodeInput(
        map['tableMappings'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetEndpointArn: pulumi.decodeInput(
        map['targetEndpointArn'],
        pulumi.decodeString,
      ),
    );
  }
}
