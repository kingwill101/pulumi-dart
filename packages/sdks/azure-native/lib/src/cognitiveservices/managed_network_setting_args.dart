// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_network_settings_properties.dart';

/// {@template pulumi_cognitiveservices_managed_network_setting_args_doc}
/// The set of arguments for ManagedNetworkSetting.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_managed_network_setting_args_doc}
class const ManagedNetworkSettingArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Name of the managedNetwork associated with the cognitive services account. Only 'default' is supported.
  final pulumi.Input<String?>? managedNetworkName,

  /// The properties of the managed network settings of a cognitive services account.
  final pulumi.Input<ManagedNetworkSettingsProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'managedNetworkName': ?managedNetworkName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNetworkSettingsProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      managedNetworkName: pulumi.decodeOptionalInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagedNetworkSettingsProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
