// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_channel_profile.dart';
import 'deployment_instagram_credentials.dart';
import 'deployment_model_settings.dart';
import 'deployment_whatsapp_credentials.dart';

/// Input properties used for looking up and filtering Deployment resources.
class const DeploymentState({
  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? app,

  /// The resource name of the app version to deploy.
  /// Format:
  /// projects/{project}/locations/{location}/apps/{app}/versions/{version}
  final pulumi.Input<String?>? appVersion,

  /// A ChannelProfile configures the agent's behavior for a specific communication
  /// channel, such as web UI or telephony.
  /// Structure is documented below.
  final pulumi.Input<DeploymentChannelProfile?>? channelProfile,

  /// Timestamp when this deployment was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Display name of the deployment.
  final pulumi.Input<String?>? displayName,

  /// Etag used to ensure the object hasn't changed during a read-modify-write
  /// operation. If the etag is empty, the update will overwrite any concurrent
  /// changes.
  final pulumi.Input<String?>? etag,

  /// Ephemeral Meta credentials required when configuring an Instagram channel profile.
  /// Structure is documented below.
  final pulumi.Input<DeploymentInstagramCredentials?>? instagramCredentials,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// The modality of the deployment.
  /// Possible values are: `MODALITY_TEXT`, `MODALITY_VOICE`, `MODALITY_VIDEO`.
  final pulumi.Input<String?>? modality,

  /// Model settings for the deployment.
  /// Overrides model settings configured at the app/agent levels.
  /// Structure is documented below.
  final pulumi.Input<DeploymentModelSettings?>? modelSettings,

  /// Identifier. The resource name of the deployment.
  /// Format:
  /// projects/{project}/locations/{location}/apps/{app}/deployments/{deployment}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Timestamp when this deployment was last updated.
  final pulumi.Input<String?>? updateTime,

  /// Ephemeral Meta credentials required when configuring a WhatsApp channel profile.
  /// Structure is documented below.
  final pulumi.Input<DeploymentWhatsappCredentials?>? whatsappCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'app': ?app,
      'appVersion': ?appVersion,
      'channelProfile':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentChannelProfile,
            Map<String, dynamic>
          >(channelProfile, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'etag': ?etag,
      'instagramCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentInstagramCredentials,
            Map<String, dynamic>
          >(instagramCredentials, (value) => value.toMap()),
      'location': ?location,
      'modality': ?modality,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentModelSettings,
            Map<String, dynamic>
          >(modelSettings, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'updateTime': ?updateTime,
      'whatsappCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentWhatsappCredentials,
            Map<String, dynamic>
          >(whatsappCredentials, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      app: pulumi.decodeOptionalInput(map['app'], pulumi.decodeString),
      appVersion: pulumi.decodeOptionalInput(
        map['appVersion'],
        pulumi.decodeString,
      ),
      channelProfile: pulumi.decodeOptionalObjectInput(
        map['channelProfile'],
        DeploymentChannelProfile.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      instagramCredentials: pulumi.decodeOptionalObjectInput(
        map['instagramCredentials'],
        DeploymentInstagramCredentials.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      modality: pulumi.decodeOptionalInput(
        map['modality'],
        pulumi.decodeString,
      ),
      modelSettings: pulumi.decodeOptionalObjectInput(
        map['modelSettings'],
        DeploymentModelSettings.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      whatsappCredentials: pulumi.decodeOptionalObjectInput(
        map['whatsappCredentials'],
        DeploymentWhatsappCredentials.fromMap,
      ),
    );
  }
}
