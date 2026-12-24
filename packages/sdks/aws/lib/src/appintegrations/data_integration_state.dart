// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_integration_schedule_config.dart';

/// Input properties used for looking up and filtering DataIntegration resources.
class const DataIntegrationState({
  /// ARN of the Data Integration.
  final pulumi.Input<String?>? arn,

  /// Description of the Data Integration.
  final pulumi.Input<String?>? description,

  /// KMS key ARN for the Data Integration.
  final pulumi.Input<String?>? kmsKey,

  /// Name of the Data Integration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block that defines the name of the data and how often it should be pulled from the source. See `scheduleConfig` Block for details.
  final pulumi.Input<DataIntegrationScheduleConfig?>? scheduleConfig,

  /// URI of the data source. Create an AppFlow Connector Profile and reference the name of the profile in the URL. An example of this value for Salesforce is `Salesforce://AppFlow/example` where `example` is the name of the AppFlow Connector Profile.
  final pulumi.Input<String?>? sourceUri,

  /// Tags to apply to the Data Integration. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'kmsKey': ?kmsKey,
      'name': ?name,
      'region': ?region,
      'scheduleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataIntegrationScheduleConfig,
            Map<String, dynamic>
          >(scheduleConfig, (value) => value.toMap()),
      'sourceUri': ?sourceUri,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduleConfig: pulumi.decodeOptionalObjectInput(
        map['scheduleConfig'],
        DataIntegrationScheduleConfig.fromMap,
      ),
      sourceUri: pulumi.decodeOptionalInput(
        map['sourceUri'],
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
    );
  }
}
