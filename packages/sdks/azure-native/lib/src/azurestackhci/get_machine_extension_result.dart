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

  /// How the extension handler should be forced to update even if the extension configuration has not changed.
  final String? forceUpdateTag,

  /// The Id.
  final String? id,

  /// The machine extension instance view.
  final MachineExtensionPropertiesResponseInstanceView? instanceView,

  /// The location.
  final String? location,

  /// The name.
  final String? name,

  /// The extension can contain either protectedSettings or protectedSettingsFromKeyVault or no protected settings at all.
  final dynamic protectedSettings,

  /// The provisioning state, which only appears in the response.
  final String? provisioningState,

  /// The name of the extension handler publisher.
  final String? publisher,

  /// Json formatted public settings for the extension.
  final dynamic settings,

  /// The system data.
  final SystemDataResponse? systemData,

  /// The Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,

  /// Specifies the version of the script handler.
  final String? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'azureApiVersion': ?azureApiVersion,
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
