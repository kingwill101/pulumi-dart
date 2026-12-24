// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_store_setting_value.dart';

/// {@template pulumi_dataflow_config_store_setting_config_store_setting_args_doc}
/// The set of arguments for ConfigStoreSetting.
/// {@endtemplate}
/// {@macro pulumi_dataflow_config_store_setting_config_store_setting_args_doc}
class const ConfigStoreSettingArgs({
  /// The ID of the config store setting (e.g. `defaultLauncherMachineType`).
  required final pulumi.Input<String> configStoreSettingId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The Dataflow region for the setting (e.g. `us-central1`).
  required final pulumi.Input<String> location,

  /// The parent resource in which to create the config store setting.
  /// Must be in one of the following formats:
  /// * `projects/{project_number}` (numeric project number is required)
  /// * `folders/{folder_id}`
  /// * `organizations/{organization_id}`
  required final pulumi.Input<String> parent,

  /// The configuration value of the setting.
  /// Structure is documented below.
  required final pulumi.Input<ConfigStoreSettingValue> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configStoreSettingId': configStoreSettingId,
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'parent': parent,
      'value':
          pulumi.Input.mapInputValue<
            ConfigStoreSettingValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configStoreSettingId: pulumi.decodeInput(
        map['configStoreSettingId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        ConfigStoreSettingValue.fromMap,
      ),
    );
  }
}
