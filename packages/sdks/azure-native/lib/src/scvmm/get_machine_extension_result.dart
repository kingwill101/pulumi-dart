// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_extension_properties_response_instance_view.dart';
import 'system_data_response.dart';

/// Result data returned by getMachineExtension.
class const GetMachineExtensionResult({
  /// Indicates whether the extension should use a newer minor version if one is available at deployment time. Once deployed, however, the extension will not upgrade minor versions unless redeployed, even with this property set to true.
  final bool? autoUpgradeMinorVersion,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Indicates whether the extension should be automatically upgraded by the platform if there is a newer version available.
  final bool? enableAutomaticUpgrade,

  /// How the extension handler should be forced to update even if the extension configuration has not changed.
  final String? forceUpdateTag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The machine extension instance view.
  final MachineExtensionPropertiesResponseInstanceView? instanceView,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The extension can contain either protectedSettings or protectedSettingsFromKeyVault or no protected settings at all.
  final dynamic protectedSettings,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The name of the extension handler publisher.
  final String? publisher,

  /// Json formatted public settings for the extension.
  final dynamic settings,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Specifies the version of the script handler.
  final String? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'azureApiVersion': ?azureApiVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'forceUpdateTag': ?forceUpdateTag,
      'id': ?id,
      'instanceView': ?instanceView?.toMap(),
      'location': ?location,
      'name': ?name,
      'protectedSettings': ?protectedSettings,
      'provisioningState': ?provisioningState,
      'publisher': ?publisher,
      'settings': ?settings,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeMinorVersion: pulumi.decodeOptional(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      enableAutomaticUpgrade: pulumi.decodeOptional(
        map['enableAutomaticUpgrade'],
        pulumi.decodeBool,
      ),
      forceUpdateTag: pulumi.decodeOptional(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        MachineExtensionPropertiesResponseInstanceView.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeOptional(
        map['protectedSettings'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptional(map['publisher'], pulumi.decodeString),
      settings: pulumi.decodeOptional(map['settings'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptional(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
