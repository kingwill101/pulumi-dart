// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_assuredworkloads_v1beta1_workload_resource_settings_resource_type.dart';

/// Represent the custom settings for the resources to be created.
class const GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettings({
  /// User-assigned resource display name. If not empty it will be used to create a resource with the specified name.
  final pulumi.Input<String?>? displayName,

  /// Resource identifier. For a project this represents project_id. If the project is already taken, the workload creation will fail. For KeyRing, this represents the keyring_id. For a folder, don't set this value as folder_id is assigned by Google.
  final pulumi.Input<String?>? resourceId,

  /// Indicates the type of resource. This field should be specified to correspond the id to the right project type (CONSUMER_PROJECT or ENCRYPTION_KEYS_PROJECT)
  final pulumi.Input<
    GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResourceType?
  >?
  resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'resourceId': ?resourceId,
      'resourceType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResourceType,
            String
          >(resourceType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeEnumOptionalInput(
        map['resourceType'],
        GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResourceType
            .fromValue,
      ),
    );
  }
}
