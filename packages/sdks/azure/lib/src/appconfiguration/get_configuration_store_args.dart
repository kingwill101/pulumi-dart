// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_get_configuration_store_get_configuration_store_args_doc}
/// Arguments for getConfigurationStore.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_get_configuration_store_get_configuration_store_args_doc}
class const GetConfigurationStoreArgs({
  /// The Name of this App Configuration.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the App Configuration exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
