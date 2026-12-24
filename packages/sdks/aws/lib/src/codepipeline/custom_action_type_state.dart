// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_action_type_configuration_property.dart';
import 'custom_action_type_input_artifact_details.dart';
import 'custom_action_type_output_artifact_details.dart';
import 'custom_action_type_settings.dart';

/// Input properties used for looking up and filtering CustomActionType resources.
class const CustomActionTypeState({
  /// The action ARN.
  final pulumi.Input<String?>? arn,

  /// The category of the custom action. Valid values: `Source`, `Build`, `Deploy`, `Test`, `Invoke`, `Approval`
  final pulumi.Input<String?>? category,

  /// The configuration properties for the custom action. Max 10 items.
  final pulumi.Input<List<CustomActionTypeConfigurationProperty>?>?
  configurationProperties,
  final pulumi.Input<CustomActionTypeInputArtifactDetails?>?
  inputArtifactDetails,
  final pulumi.Input<CustomActionTypeOutputArtifactDetails?>?
  outputArtifactDetails,

  /// The creator of the action being called.
  final pulumi.Input<String?>? owner,
  final pulumi.Input<String?>? providerName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<CustomActionTypeSettings?>? settings,
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'category': ?category,
      'configurationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomActionTypeConfigurationProperty>,
            List<Map<String, dynamic>>
          >(
            configurationProperties,
            (value) =>
                pulumi.Input.encodeList<
                  CustomActionTypeConfigurationProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputArtifactDetails':
          ?pulumi.Input.mapOptionalInputValue<
            CustomActionTypeInputArtifactDetails,
            Map<String, dynamic>
          >(inputArtifactDetails, (value) => value.toMap()),
      'outputArtifactDetails':
          ?pulumi.Input.mapOptionalInputValue<
            CustomActionTypeOutputArtifactDetails,
            Map<String, dynamic>
          >(outputArtifactDetails, (value) => value.toMap()),
      'owner': ?owner,
      'providerName': ?providerName,
      'region': ?region,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            CustomActionTypeSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      configurationProperties: pulumi.decodeOptionalInput(
        map['configurationProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomActionTypeConfigurationProperty.fromMap,
        ),
      ),
      inputArtifactDetails: pulumi.decodeOptionalObjectInput(
        map['inputArtifactDetails'],
        CustomActionTypeInputArtifactDetails.fromMap,
      ),
      outputArtifactDetails: pulumi.decodeOptionalObjectInput(
        map['outputArtifactDetails'],
        CustomActionTypeOutputArtifactDetails.fromMap,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        CustomActionTypeSettings.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
