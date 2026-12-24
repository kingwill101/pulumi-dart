// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'per_node_extension_state_response.dart';
import 'system_data_response.dart';

/// Result data returned by getExtension.
class const GetExtensionResult({
  /// Aggregate state of Arc Extensions across the nodes in this HCI cluster.
  final String? aggregateState,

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

  /// Indicates if the extension is managed by azure or the user.
  final String? managedBy,

  /// The name of the resource
  final String? name,

  /// State of Arc Extension in each of the nodes.
  final List<PerNodeExtensionStateResponse>? perNodeExtensionDetails,

  /// Protected settings (may contain secrets).
  final dynamic protectedSettings,

  /// Provisioning state of the Extension proxy resource.
  final String? provisioningState,

  /// The name of the extension handler publisher.
  final String? publisher,

  /// Json formatted public settings for the extension.
  final dynamic settings,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Specifies the version of the script handler. Latest version would be used if not specified.
  final String? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregateState': ?aggregateState,
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'azureApiVersion': ?azureApiVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'forceUpdateTag': ?forceUpdateTag,
      'id': ?id,
      'managedBy': ?managedBy,
      'name': ?name,
      'perNodeExtensionDetails': ?switch (perNodeExtensionDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PerNodeExtensionStateResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'protectedSettings': ?protectedSettings,
      'provisioningState': ?provisioningState,
      'publisher': ?publisher,
      'settings': ?settings,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregateState: pulumi.decodeOptional(
        map['aggregateState'],
        pulumi.decodeString,
      ),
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
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      perNodeExtensionDetails: pulumi.decodeOptional(
        map['perNodeExtensionDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          PerNodeExtensionStateResponse.fromMap,
        ),
      ),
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptional(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
