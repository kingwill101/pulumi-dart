import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of resource. This field should be specified to correspond the id to the right project type (CONSUMER_PROJECT or ENCRYPTION_KEYS_PROJECT)
enum GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResourceType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  resourceTypeUnspecified("RESOURCE_TYPE_UNSPECIFIED"),
  consumerProject("CONSUMER_PROJECT"),
  consumerFolder("CONSUMER_FOLDER"),
  encryptionKeysProject("ENCRYPTION_KEYS_PROJECT"),
  keyring("KEYRING");

  static GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResourceType
  fromValue(String value) => switch (value) {
    "RESOURCE_TYPE_UNSPECIFIED" => .resourceTypeUnspecified,
    "CONSUMER_PROJECT" => .consumerProject,
    "CONSUMER_FOLDER" => .consumerFolder,
    "ENCRYPTION_KEYS_PROJECT" => .encryptionKeysProject,
    "KEYRING" => .keyring,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAssuredworkloadsV1beta1WorkloadResourceSettingsResourceType value: $value',
    ),
  };
}
