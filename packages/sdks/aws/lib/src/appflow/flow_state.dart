// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_destination_flow_config.dart';
import 'flow_metadata_catalog_config.dart';
import 'flow_source_flow_config.dart';
import 'flow_task.dart';
import 'flow_trigger_config.dart';

/// Input properties used for looking up and filtering Flow resources.
class const FlowState({
  /// Flow's ARN.
  final pulumi.Input<String?>? arn,

  /// Description of the flow.
  final pulumi.Input<String?>? description,

  /// Configuration that controls how Amazon AppFlow places data in the destination connector. See the `destinationFlowConfig` Block for details.
  final pulumi.Input<List<FlowDestinationFlowConfig>?>? destinationFlowConfigs,

  /// Current status of the flow.
  final pulumi.Input<String?>? flowStatus,

  /// ARN of the KMS key you provide for encryption. Required if you do not want to use the Amazon AppFlow-managed KMS key. Uses the Amazon AppFlow-managed KMS key when not provided.
  final pulumi.Input<String?>? kmsArn,

  /// Configuration that determines how Amazon AppFlow catalogs the data that the flow transfers. See the `metadataCatalogConfig` Block for details.
  final pulumi.Input<FlowMetadataCatalogConfig?>? metadataCatalogConfig,

  /// Name of the flow.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration that controls how Amazon AppFlow retrieves data from the source connector. See the `sourceFlowConfig` Block for details.
  final pulumi.Input<FlowSourceFlowConfig?>? sourceFlowConfig,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Tasks that Amazon AppFlow performs while transferring the data in the flow run. See the `task` Block for details.
  final pulumi.Input<List<FlowTask>?>? tasks,

  /// Configuration that determines how and when the flow runs. See the `triggerConfig` Block for details.
  final pulumi.Input<FlowTriggerConfig?>? triggerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'destinationFlowConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlowDestinationFlowConfig>,
            List<Map<String, dynamic>>
          >(
            destinationFlowConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  FlowDestinationFlowConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'flowStatus': ?flowStatus,
      'kmsArn': ?kmsArn,
      'metadataCatalogConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowMetadataCatalogConfig,
            Map<String, dynamic>
          >(metadataCatalogConfig, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'sourceFlowConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowSourceFlowConfig,
            Map<String, dynamic>
          >(sourceFlowConfig, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tasks':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlowTask>,
            List<Map<String, dynamic>>
          >(
            tasks,
            (value) => pulumi.Input.encodeList<FlowTask, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'triggerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowTriggerConfig,
            Map<String, dynamic>
          >(triggerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationFlowConfigs: pulumi.decodeOptionalInput(
        map['destinationFlowConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, FlowDestinationFlowConfig.fromMap),
      ),
      flowStatus: pulumi.decodeOptionalInput(
        map['flowStatus'],
        pulumi.decodeString,
      ),
      kmsArn: pulumi.decodeOptionalInput(map['kmsArn'], pulumi.decodeString),
      metadataCatalogConfig: pulumi.decodeOptionalObjectInput(
        map['metadataCatalogConfig'],
        FlowMetadataCatalogConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceFlowConfig: pulumi.decodeOptionalObjectInput(
        map['sourceFlowConfig'],
        FlowSourceFlowConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tasks: pulumi.decodeOptionalInput(
        map['tasks'],
        (value) => pulumi.decodeObjectList(value, FlowTask.fromMap),
      ),
      triggerConfig: pulumi.decodeOptionalObjectInput(
        map['triggerConfig'],
        FlowTriggerConfig.fromMap,
      ),
    );
  }
}
