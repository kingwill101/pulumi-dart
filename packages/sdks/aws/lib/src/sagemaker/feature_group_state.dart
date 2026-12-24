// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_group_feature_definition.dart';
import 'feature_group_offline_store_config.dart';
import 'feature_group_online_store_config.dart';
import 'feature_group_throughput_config.dart';

/// Input properties used for looking up and filtering FeatureGroup resources.
class const FeatureGroupState({
  /// ARN assigned by AWS to this feature_group.
  final pulumi.Input<String?>? arn,

  /// A free-form description of a Feature Group.
  final pulumi.Input<String?>? description,

  /// The name of the feature that stores the EventTime of a Record in a Feature Group.
  final pulumi.Input<String?>? eventTimeFeatureName,

  /// A list of Feature names and types. See Feature Definition Below.
  final pulumi.Input<List<FeatureGroupFeatureDefinition>?>? featureDefinitions,

  /// The name of the Feature Group. The name must be unique within an AWS Region in an AWS account.
  final pulumi.Input<String?>? featureGroupName,

  /// The Offline Feature Store Configuration. See Offline Store Config Below.
  final pulumi.Input<FeatureGroupOfflineStoreConfig?>? offlineStoreConfig,

  /// The Online Feature Store Configuration. See Online Store Config Below.
  final pulumi.Input<FeatureGroupOnlineStoreConfig?>? onlineStoreConfig,

  /// The name of the Feature whose value uniquely identifies a Record defined in the Feature Store. Only the latest record per identifier value will be stored in the Online Store.
  final pulumi.Input<String?>? recordIdentifierFeatureName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARN of the IAM execution role used to persist data into the Offline Store if an `offlineStoreConfig` is provided.
  final pulumi.Input<String?>? roleArn,

  /// Map of resource tags for the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<FeatureGroupThroughputConfig?>? throughputConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'eventTimeFeatureName': ?eventTimeFeatureName,
      'featureDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FeatureGroupFeatureDefinition>,
            List<Map<String, dynamic>>
          >(
            featureDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  FeatureGroupFeatureDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'featureGroupName': ?featureGroupName,
      'offlineStoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureGroupOfflineStoreConfig,
            Map<String, dynamic>
          >(offlineStoreConfig, (value) => value.toMap()),
      'onlineStoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureGroupOnlineStoreConfig,
            Map<String, dynamic>
          >(onlineStoreConfig, (value) => value.toMap()),
      'recordIdentifierFeatureName': ?recordIdentifierFeatureName,
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'throughputConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureGroupThroughputConfig,
            Map<String, dynamic>
          >(throughputConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eventTimeFeatureName: pulumi.decodeOptionalInput(
        map['eventTimeFeatureName'],
        pulumi.decodeString,
      ),
      featureDefinitions: pulumi.decodeOptionalInput(
        map['featureDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          FeatureGroupFeatureDefinition.fromMap,
        ),
      ),
      featureGroupName: pulumi.decodeOptionalInput(
        map['featureGroupName'],
        pulumi.decodeString,
      ),
      offlineStoreConfig: pulumi.decodeOptionalObjectInput(
        map['offlineStoreConfig'],
        FeatureGroupOfflineStoreConfig.fromMap,
      ),
      onlineStoreConfig: pulumi.decodeOptionalObjectInput(
        map['onlineStoreConfig'],
        FeatureGroupOnlineStoreConfig.fromMap,
      ),
      recordIdentifierFeatureName: pulumi.decodeOptionalInput(
        map['recordIdentifierFeatureName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throughputConfig: pulumi.decodeOptionalObjectInput(
        map['throughputConfig'],
        FeatureGroupThroughputConfig.fromMap,
      ),
    );
  }
}
