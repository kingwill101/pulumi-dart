// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_get_managed_network_setting_args_doc}
/// Arguments for getManagedNetworkSetting.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_get_managed_network_setting_args_doc}
class const GetManagedNetworkSettingArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Name of the managedNetwork associated with the cognitive services account. Only 'default' is supported.
  required final pulumi.Input<String> managedNetworkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'managedNetworkName': managedNetworkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      managedNetworkName: pulumi.decodeInput(
        map['managedNetworkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
