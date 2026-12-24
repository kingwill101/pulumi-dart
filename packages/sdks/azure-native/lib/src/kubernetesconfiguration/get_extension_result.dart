// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'extension_response_aks_assigned_identity.dart';
import 'extension_status_response.dart';
import 'identity_response.dart';
import 'plan_response.dart';
import 'scope_response.dart';
import 'system_data_response.dart';

/// Result data returned by getExtension.
class GetExtensionResult {
  /// Identity of the Extension resource in an AKS cluster
  final ExtensionResponseAksAssignedIdentity? aksAssignedIdentity;

  /// Flag to note if this extension participates in auto upgrade of minor version, or not.
  final bool? autoUpgradeMinorVersion;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Configuration settings that are sensitive, as name-value pairs for configuring this extension.
  final Map<String, String>? configurationProtectedSettings;

  /// Configuration settings, as name-value pairs for configuring this extension.
  final Map<String, String>? configurationSettings;

  /// Currently installed version of the extension.
  final String? currentVersion;

  /// Custom Location settings properties.
  final Map<String, String>? customLocationSettings;

  /// Error information from the Agent - e.g. errors during installation.
  final ErrorDetailResponse? errorInfo;

  /// Type of the Extension, of which this resource is an instance of.  It must be one of the Extension Types registered with Microsoft.KubernetesConfiguration by the Extension publisher.
  final String? extensionType;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Identity of the Extension resource
  final IdentityResponse? identity;

  /// Flag to note if this extension is a system extension
  final bool? isSystemExtension;

  /// The name of the resource
  final String? name;

  /// Uri of the Helm package
  final String? packageUri;

  /// The plan information.
  final PlanResponse? plan;

  /// Status of installation of this extension.
  final String? provisioningState;

  /// ReleaseTrain this extension participates in for auto-upgrade (e.g. Stable, Preview, etc.) - only if autoUpgradeMinorVersion is 'true'.
  final String? releaseTrain;

  /// Scope at which the extension is installed.
  final ScopeResponse? scope;

  /// Status from this extension.
  final List<ExtensionStatusResponse>? statuses;

  /// Top level metadata https://github.com/Azure/azure-resource-manager-rpc/blob/master/v1.0/common-api-contracts.md#system-metadata-for-all-azure-resources
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// User-specified version of the extension for this extension to 'pin'. To use 'version', autoUpgradeMinorVersion must be 'false'.
  final String? version;

  /// Creates a new [GetExtensionResult].
  /// [aksAssignedIdentity] Identity of the Extension resource in an AKS cluster
  /// [autoUpgradeMinorVersion] Flag to note if this extension participates in auto upgrade of minor version, or not.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [configurationProtectedSettings] Configuration settings that are sensitive, as name-value pairs for configuring this extension.
  /// [configurationSettings] Configuration settings, as name-value pairs for configuring this extension.
  /// [currentVersion] Currently installed version of the extension.
  /// [customLocationSettings] Custom Location settings properties.
  /// [errorInfo] Error information from the Agent - e.g. errors during installation.
  /// [extensionType] Type of the Extension, of which this resource is an instance of.  It must be one of the Extension Types registered with Microsoft.KubernetesConfiguration by the Extension publisher.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] Identity of the Extension resource
  /// [isSystemExtension] Flag to note if this extension is a system extension
  /// [name] The name of the resource
  /// [packageUri] Uri of the Helm package
  /// [plan] The plan information.
  /// [provisioningState] Status of installation of this extension.
  /// [releaseTrain] ReleaseTrain this extension participates in for auto-upgrade (e.g. Stable, Preview, etc.) - only if autoUpgradeMinorVersion is 'true'.
  /// [scope] Scope at which the extension is installed.
  /// [statuses] Status from this extension.
  /// [systemData] Top level metadata https://github.com/Azure/azure-resource-manager-rpc/blob/master/v1.0/common-api-contracts.md#system-metadata-for-all-azure-resources
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [version] User-specified version of the extension for this extension to 'pin'. To use 'version', autoUpgradeMinorVersion must be 'false'.
  new({
    this.aksAssignedIdentity,
    bool? autoUpgradeMinorVersion,
    this.azureApiVersion,
    this.configurationProtectedSettings,
    this.configurationSettings,
    this.currentVersion,
    this.customLocationSettings,
    this.errorInfo,
    this.extensionType,
    this.id,
    this.identity,
    bool? isSystemExtension,
    this.name,
    this.packageUri,
    this.plan,
    this.provisioningState,
    String? releaseTrain,
    this.scope,
    this.statuses,
    this.systemData,
    this.type,
    this.version,
  }) : autoUpgradeMinorVersion = autoUpgradeMinorVersion ?? true,
       isSystemExtension = isSystemExtension ?? false,
       releaseTrain = releaseTrain ?? 'Stable';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aksAssignedIdentity': ?aksAssignedIdentity?.toMap(),
      'autoUpgradeMinorVersion': ?autoUpgradeMinorVersion,
      'azureApiVersion': ?azureApiVersion,
      'configurationProtectedSettings': ?configurationProtectedSettings,
      'configurationSettings': ?configurationSettings,
      'currentVersion': ?currentVersion,
      'customLocationSettings': ?customLocationSettings,
      'errorInfo': ?errorInfo?.toMap(),
      'extensionType': ?extensionType,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'isSystemExtension': ?isSystemExtension,
      'name': ?name,
      'packageUri': ?packageUri,
      'plan': ?plan?.toMap(),
      'provisioningState': ?provisioningState,
      'releaseTrain': ?releaseTrain,
      'scope': ?scope?.toMap(),
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExtensionStatusResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aksAssignedIdentity: pulumi.decodeNullableObject(
        map['aksAssignedIdentity'],
        ExtensionResponseAksAssignedIdentity.fromMap,
      ),
      autoUpgradeMinorVersion: pulumi.decodeOptional(
        map['autoUpgradeMinorVersion'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationProtectedSettings: pulumi.decodeOptional(
        map['configurationProtectedSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      configurationSettings: pulumi.decodeOptional(
        map['configurationSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      currentVersion: pulumi.decodeOptional(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      customLocationSettings: pulumi.decodeOptional(
        map['customLocationSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      errorInfo: pulumi.decodeNullableObject(
        map['errorInfo'],
        ErrorDetailResponse.fromMap,
      ),
      extensionType: pulumi.decodeOptional(
        map['extensionType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      isSystemExtension: pulumi.decodeOptional(
        map['isSystemExtension'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageUri: pulumi.decodeOptional(map['packageUri'], pulumi.decodeString),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      releaseTrain: pulumi.decodeOptional(
        map['releaseTrain'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeNullableObject(map['scope'], ScopeResponse.fromMap),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, ExtensionStatusResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
