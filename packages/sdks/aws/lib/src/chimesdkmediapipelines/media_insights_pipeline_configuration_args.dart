// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'media_insights_pipeline_configuration_element.dart';
import 'media_insights_pipeline_configuration_real_time_alert_configuration.dart';

/// {@template pulumi_chimesdkmediapipelines_media_insights_pipeline_configuration_media_insights_pipeline_configuration_args_doc}
/// The set of arguments for MediaInsightsPipelineConfiguration.
/// {@endtemplate}
/// {@macro pulumi_chimesdkmediapipelines_media_insights_pipeline_configuration_media_insights_pipeline_configuration_args_doc}
class const MediaInsightsPipelineConfigurationArgs({
  /// Collection of processors and sinks to transform media and deliver data.
  required final pulumi.Input<List<MediaInsightsPipelineConfigurationElement>>
  elements,

  /// Configuration name.
  final pulumi.Input<String?>? name,

  /// Configuration for real-time alert rules to send EventBridge notifications when certain conditions are met.
  final pulumi.Input<
    MediaInsightsPipelineConfigurationRealTimeAlertConfiguration?
  >?
  realTimeAlertConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of IAM Role used by service to invoke processors and sinks specified by configuration elements.
  required final pulumi.Input<String> resourceAccessRoleArn,

  /// Key-value map of tags for the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elements':
          pulumi.Input.mapInputValue<
            List<MediaInsightsPipelineConfigurationElement>,
            List<Map<String, dynamic>>
          >(
            elements,
            (value) =>
                pulumi.Input.encodeList<
                  MediaInsightsPipelineConfigurationElement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'realTimeAlertConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MediaInsightsPipelineConfigurationRealTimeAlertConfiguration,
            Map<String, dynamic>
          >(realTimeAlertConfiguration, (value) => value.toMap()),
      'region': ?region,
      'resourceAccessRoleArn': resourceAccessRoleArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elements: pulumi.decodeInput(
        map['elements'],
        (value) => pulumi.decodeObjectList(
          value,
          MediaInsightsPipelineConfigurationElement.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      realTimeAlertConfiguration: pulumi.decodeOptionalObjectInput(
        map['realTimeAlertConfiguration'],
        MediaInsightsPipelineConfigurationRealTimeAlertConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceAccessRoleArn: pulumi.decodeInput(
        map['resourceAccessRoleArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
