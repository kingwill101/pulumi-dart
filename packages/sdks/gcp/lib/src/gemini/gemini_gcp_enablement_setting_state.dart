// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GeminiGcpEnablementSetting resources.
class const GeminiGcpEnablementSettingState({
  /// Create time stamp.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// (Optional, Deprecated)
  /// Whether web grounding should be disabled.
  ///
  /// &gt; **Warning:** `disableWebGrounding` is deprecated. Use `webGroundingType` instead.
  final pulumi.Input<bool?>? disableWebGrounding,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Whether customer data sharing should be enabled.
  final pulumi.Input<bool?>? enableCustomerDataSharing,

  /// The Cloud Storage bucket name allocated for this setting.
  /// Note: Please make sure the cloudaicompanion service agent
  /// `service-&lt;PROJECT-NUMBER&gt;@gcp-sa-cloudaicompanion.iam.gserviceaccount.com`
  /// has `storage.objects.get` and `storage.objects.create` permission to the
  /// Cloud Storage bucket.
  final pulumi.Input<String?>? gcsBucket,

  /// The Gemini enterprise project for this setting.
  /// Format: projects/{project}
  /// The `{project}` segment can be the project ID or project number.
  final pulumi.Input<String?>? geminiEnterpriseProject,

  /// Id of the Gemini Gcp Enablement setting.
  final pulumi.Input<String?>? geminiGcpEnablementSettingId,

  /// Indicates whether custom instructions are defined.
  final pulumi.Input<bool?>? hasCustomInstructions,

  /// Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Whether resource mutations should be enabled.
  final pulumi.Input<bool?>? mutationsEnabled,

  /// Identifier. Name of the resource.
  /// Format:projects/{project}/locations/{location}/geminiGcpEnablementSettings/{geminiGcpEnablementSetting}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Specifies the release channel for Gemini features. The release channel determines which set of features are available to the user.
  /// Possible values are: `STABLE`, `EXPERIMENTAL`.
  final pulumi.Input<String?>? releaseChannel,

  /// Update time stamp.
  final pulumi.Input<String?>? updateTime,

  /// Web grounding type.
  /// Possible values:
  /// GROUNDING_WITH_GOOGLE_SEARCH
  /// WEB_GROUNDING_FOR_ENTERPRISE
  final pulumi.Input<String?>? webGroundingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'disableWebGrounding': ?disableWebGrounding,
      'effectiveLabels': ?effectiveLabels,
      'enableCustomerDataSharing': ?enableCustomerDataSharing,
      'gcsBucket': ?gcsBucket,
      'geminiEnterpriseProject': ?geminiEnterpriseProject,
      'geminiGcpEnablementSettingId': ?geminiGcpEnablementSettingId,
      'hasCustomInstructions': ?hasCustomInstructions,
      'labels': ?labels,
      'location': ?location,
      'mutationsEnabled': ?mutationsEnabled,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'releaseChannel': ?releaseChannel,
      'updateTime': ?updateTime,
      'webGroundingType': ?webGroundingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disableWebGrounding: pulumi.decodeOptionalInput(
        map['disableWebGrounding'],
        pulumi.decodeBool,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableCustomerDataSharing: pulumi.decodeOptionalInput(
        map['enableCustomerDataSharing'],
        pulumi.decodeBool,
      ),
      gcsBucket: pulumi.decodeOptionalInput(
        map['gcsBucket'],
        pulumi.decodeString,
      ),
      geminiEnterpriseProject: pulumi.decodeOptionalInput(
        map['geminiEnterpriseProject'],
        pulumi.decodeString,
      ),
      geminiGcpEnablementSettingId: pulumi.decodeOptionalInput(
        map['geminiGcpEnablementSettingId'],
        pulumi.decodeString,
      ),
      hasCustomInstructions: pulumi.decodeOptionalInput(
        map['hasCustomInstructions'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mutationsEnabled: pulumi.decodeOptionalInput(
        map['mutationsEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      releaseChannel: pulumi.decodeOptionalInput(
        map['releaseChannel'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      webGroundingType: pulumi.decodeOptionalInput(
        map['webGroundingType'],
        pulumi.decodeString,
      ),
    );
  }
}
