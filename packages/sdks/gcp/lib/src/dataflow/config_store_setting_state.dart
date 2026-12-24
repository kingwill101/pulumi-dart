// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_store_setting_value.dart';

/// Input properties used for looking up and filtering ConfigStoreSetting resources.
class const ConfigStoreSettingState({
  /// The ID of the config store setting (e.g. `defaultLauncherMachineType`).
  final pulumi.Input<String?>? configStoreSettingId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The Dataflow region for the setting (e.g. `us-central1`).
  final pulumi.Input<String?>? location,

  /// The resource name of the setting.
  /// Format: `projects/{project_number}/locations/{location}/configStoreSettings/{config_store_setting_id}`
  /// or `folders/{folder_id}/locations/{location}/configStoreSettings/{config_store_setting_id}`
  /// or `organizations/{organization_id}/locations/{location}/configStoreSettings/{config_store_setting_id}`
  final pulumi.Input<String?>? name,

  /// The parent resource in which to create the config store setting.
  /// Must be in one of the following formats:
  /// * `projects/{project_number}` (numeric project number is required)
  /// * `folders/{folder_id}`
  /// * `organizations/{organization_id}`
  final pulumi.Input<String?>? parent,

  /// The configuration value of the setting.
  /// Structure is documented below.
  final pulumi.Input<ConfigStoreSettingValue?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configStoreSettingId': ?configStoreSettingId,
      'deletionPolicy': ?deletionPolicy,
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigStoreSettingValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configStoreSettingId: pulumi.decodeOptionalInput(
        map['configStoreSettingId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        ConfigStoreSettingValue.fromMap,
      ),
    );
  }
}
