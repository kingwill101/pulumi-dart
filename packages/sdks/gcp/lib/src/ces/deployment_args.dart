// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_channel_profile.dart';
import 'deployment_instagram_credentials.dart';
import 'deployment_model_settings.dart';
import 'deployment_whatsapp_credentials.dart';

/// {@template pulumi_ces_deployment_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_ces_deployment_deployment_args_doc}
class const DeploymentArgs({
  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> app,

  /// The resource name of the app version to deploy.
  /// Format:
  /// projects/{project}/locations/{location}/apps/{app}/versions/{version}
  required final pulumi.Input<String> appVersion,

  /// A ChannelProfile configures the agent's behavior for a specific communication
  /// channel, such as web UI or telephony.
  /// Structure is documented below.
  required final pulumi.Input<DeploymentChannelProfile> channelProfile,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Display name of the deployment.
  required final pulumi.Input<String> displayName,

  /// Ephemeral Meta credentials required when configuring an Instagram channel profile.
  /// Structure is documented below.
  final pulumi.Input<DeploymentInstagramCredentials?>? instagramCredentials,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The modality of the deployment.
  /// Possible values are: `MODALITY_TEXT`, `MODALITY_VOICE`, `MODALITY_VIDEO`.
  final pulumi.Input<String?>? modality,

  /// Model settings for the deployment.
  /// Overrides model settings configured at the app/agent levels.
  /// Structure is documented below.
  final pulumi.Input<DeploymentModelSettings?>? modelSettings,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Ephemeral Meta credentials required when configuring a WhatsApp channel profile.
  /// Structure is documented below.
  final pulumi.Input<DeploymentWhatsappCredentials?>? whatsappCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'app': app,
      'appVersion': appVersion,
      'channelProfile':
          pulumi.Input.mapInputValue<
            DeploymentChannelProfile,
            Map<String, dynamic>
          >(channelProfile, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'instagramCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentInstagramCredentials,
            Map<String, dynamic>
          >(instagramCredentials, (value) => value.toMap()),
      'location': location,
      'modality': ?modality,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentModelSettings,
            Map<String, dynamic>
          >(modelSettings, (value) => value.toMap()),
      'project': ?project,
      'whatsappCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentWhatsappCredentials,
            Map<String, dynamic>
          >(whatsappCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      app: pulumi.decodeInput(map['app'], pulumi.decodeString),
      appVersion: pulumi.decodeInput(map['appVersion'], pulumi.decodeString),
      channelProfile: pulumi.decodeObjectInput(
        map['channelProfile'],
        DeploymentChannelProfile.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      instagramCredentials: pulumi.decodeOptionalObjectInput(
        map['instagramCredentials'],
        DeploymentInstagramCredentials.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      modality: pulumi.decodeOptionalInput(
        map['modality'],
        pulumi.decodeString,
      ),
      modelSettings: pulumi.decodeOptionalObjectInput(
        map['modelSettings'],
        DeploymentModelSettings.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      whatsappCredentials: pulumi.decodeOptionalObjectInput(
        map['whatsappCredentials'],
        DeploymentWhatsappCredentials.fromMap,
      ),
    );
  }
}
