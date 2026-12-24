// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_fulfillment.dart';
import 'environment_text_to_speech_settings.dart';

/// {@template pulumi_diagflow_environment_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_diagflow_environment_environment_args_doc}
class const EnvironmentArgs({
  /// The agent version loaded into this environment. Supported formats:
  /// - projects/&lt;Project ID&gt;/agent/versions/&lt;Version ID&gt;
  /// - projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agent/versions/&lt;Version ID&gt;
  final pulumi.Input<String?>? agentVersion,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The developer-provided description for this environment.
  final pulumi.Input<String?>? description,

  /// (Required)
  required final pulumi.Input<String> environmentid,

  /// desc
  /// Structure is documented below.
  final pulumi.Input<EnvironmentFulfillment?>? fulfillment,

  /// (Optional)
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Text to speech settings for this environment.
  /// Structure is documented below.
  final pulumi.Input<EnvironmentTextToSpeechSettings?>? textToSpeechSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': ?agentVersion,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'environmentid': environmentid,
      'fulfillment':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentFulfillment,
            Map<String, dynamic>
          >(fulfillment, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'textToSpeechSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentTextToSpeechSettings,
            Map<String, dynamic>
          >(textToSpeechSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentid: pulumi.decodeInput(
        map['environmentid'],
        pulumi.decodeString,
      ),
      fulfillment: pulumi.decodeOptionalObjectInput(
        map['fulfillment'],
        EnvironmentFulfillment.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      textToSpeechSettings: pulumi.decodeOptionalObjectInput(
        map['textToSpeechSettings'],
        EnvironmentTextToSpeechSettings.fromMap,
      ),
    );
  }
}
