// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_action_type_configuration_property.dart';
import 'custom_action_type_input_artifact_details.dart';
import 'custom_action_type_output_artifact_details.dart';
import 'custom_action_type_settings.dart';

/// {@template pulumi_codepipeline_custom_action_type_custom_action_type_args_doc}
/// The set of arguments for CustomActionType.
/// {@endtemplate}
/// {@macro pulumi_codepipeline_custom_action_type_custom_action_type_args_doc}
class const CustomActionTypeArgs({
  /// The category of the custom action. Valid values: `Source`, `Build`, `Deploy`, `Test`, `Invoke`, `Approval`
  required final pulumi.Input<String> category,

  /// The configuration properties for the custom action. Max 10 items.
  final pulumi.Input<List<CustomActionTypeConfigurationProperty>?>?
  configurationProperties,
  required final pulumi.Input<CustomActionTypeInputArtifactDetails>
  inputArtifactDetails,
  required final pulumi.Input<CustomActionTypeOutputArtifactDetails>
  outputArtifactDetails,
  required final pulumi.Input<String> providerName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<CustomActionTypeSettings?>? settings,
  final pulumi.Input<Map<String, String>?>? tags,
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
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
          pulumi.Input.mapInputValue<
            CustomActionTypeInputArtifactDetails,
            Map<String, dynamic>
          >(inputArtifactDetails, (value) => value.toMap()),
      'outputArtifactDetails':
          pulumi.Input.mapInputValue<
            CustomActionTypeOutputArtifactDetails,
            Map<String, dynamic>
          >(outputArtifactDetails, (value) => value.toMap()),
      'providerName': providerName,
      'region': ?region,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            CustomActionTypeSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'tags': ?tags,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      configurationProperties: pulumi.decodeOptionalInput(
        map['configurationProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomActionTypeConfigurationProperty.fromMap,
        ),
      ),
      inputArtifactDetails: pulumi.decodeObjectInput(
        map['inputArtifactDetails'],
        CustomActionTypeInputArtifactDetails.fromMap,
      ),
      outputArtifactDetails: pulumi.decodeObjectInput(
        map['outputArtifactDetails'],
        CustomActionTypeOutputArtifactDetails.fromMap,
      ),
      providerName: pulumi.decodeInput(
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
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
