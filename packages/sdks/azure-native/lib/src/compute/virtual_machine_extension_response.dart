// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_secret_reference_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_extension_instance_view_response.dart';

/// Describes a Virtual Machine Extension.
class const VirtualMachineExtensionResponse({
  /// Indicates whether the extension should use a newer minor version if one is available at deployment time. Once deployed, however, the extension will not upgrade minor versions unless redeployed, even with this property set to true.
  final pulumi.Input<bool?>? autoUpgradeMinorVersion,

  /// Indicates whether the extension should be automatically upgraded by the platform if there is a newer version of the extension available.
  final pulumi.Input<bool?>? enableAutomaticUpgrade,

  /// How the extension handler should be forced to update even if the extension configuration has not changed.
  final pulumi.Input<String?>? forceUpdateTag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// The virtual machine extension instance view.
  final pulumi.Input<VirtualMachineExtensionInstanceViewResponse?>?
  instanceView,

  /// The geo-location where the resource lives
  required final pulumi.Input<String> location,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The extension can contain either protectedSettings or protectedSettingsFromKeyVault or no protected settings at all.
  final pulumi.Input<dynamic>? protectedSettings,

  /// The extensions protected settings that are passed by reference, and consumed from key vault
  final pulumi.Input<KeyVaultSecretReferenceResponse?>?
  protectedSettingsFromKeyVault,

  /// Collection of extension names after which this extension needs to be provisioned.
  final pulumi.Input<List<String>?>? provisionAfterExtensions,

  /// The provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,

  /// The name of the extension handler publisher.
  final pulumi.Input<String?>? publisher,

  /// Json formatted public settings for the extension.
  final pulumi.Input<dynamic>? settings,

  /// Indicates whether failures stemming from the extension will be suppressed (Operational failures such as not connecting to the VM will not be suppressed regardless of this value). The default is false.
  final pulumi.Input<bool?>? suppressFailures,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,

  /// Specifies the version of the script handler.
  final pulumi.Input<String?>? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'forceUpdateTag': ?forceUpdateTag,
      'id': id,
      'instanceView':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineExtensionInstanceViewResponse,
            Map<String, dynamic>
          >(instanceView, (value) => value.toMap()),
      'location': location,
      'name': name,
      'protectedSettings': ?protectedSettings,
      'protectedSettingsFromKeyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultSecretReferenceResponse,
            Map<String, dynamic>
          >(protectedSettingsFromKeyVault, (value) => value.toMap()),
      'provisionAfterExtensions': ?provisionAfterExtensions,
      'provisioningState': provisioningState,
      'publisher': ?publisher,
      'settings': ?settings,
      'suppressFailures': ?suppressFailures,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'type': type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeMinorVersion: pulumi.decodeOptionalInput(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      enableAutomaticUpgrade: pulumi.decodeOptionalInput(
        map['enableAutomaticUpgrade'],
        pulumi.decodeBool,
      ),
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeOptionalObjectInput(
        map['instanceView'],
        VirtualMachineExtensionInstanceViewResponse.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      protectedSettings: pulumi.decodeOptionalInput(
        map['protectedSettings'],
        (value) => value,
      ),
      protectedSettingsFromKeyVault: pulumi.decodeOptionalObjectInput(
        map['protectedSettingsFromKeyVault'],
        KeyVaultSecretReferenceResponse.fromMap,
      ),
      provisionAfterExtensions: pulumi.decodeOptionalInput(
        map['provisionAfterExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalInput(map['settings'], (value) => value),
      suppressFailures: pulumi.decodeOptionalInput(
        map['suppressFailures'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptionalInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
