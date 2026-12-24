// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getScript.
class GetScriptResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Flag that indicates whether to continue if one of the command fails.
  final bool? continueOnErrors;

  /// A unique string. If changed the script will be applied again.
  final String? forceUpdateTag;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The name of the resource
  final String? name;

  /// Indicates if the permissions for the script caller are kept following completion of the script.
  final String? principalPermissionsAction;

  /// The provisioned state of the resource.
  final String? provisioningState;

  /// Differentiates between the type of script commands included - Database or Cluster. The default is Database.
  final String? scriptLevel;

  /// The url to the KQL script blob file. Must not be used together with scriptContent property
  final String? scriptUrl;

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetScriptResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [continueOnErrors] Flag that indicates whether to continue if one of the command fails.
  /// [forceUpdateTag] A unique string. If changed the script will be applied again.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [name] The name of the resource
  /// [principalPermissionsAction] Indicates if the permissions for the script caller are kept following completion of the script.
  /// [provisioningState] The provisioned state of the resource.
  /// [scriptLevel] Differentiates between the type of script commands included - Database or Cluster. The default is Database.
  /// [scriptUrl] The url to the KQL script blob file. Must not be used together with scriptContent property
  /// [systemData] Metadata pertaining to creation and last modification of the resource.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    bool? continueOnErrors,
    this.forceUpdateTag,
    this.id,
    this.name,
    this.principalPermissionsAction,
    this.provisioningState,
    this.scriptLevel,
    this.scriptUrl,
    this.systemData,
    this.type,
  }) : continueOnErrors = continueOnErrors ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'continueOnErrors': ?continueOnErrors,
      'forceUpdateTag': ?forceUpdateTag,
      'id': ?id,
      'name': ?name,
      'principalPermissionsAction': ?principalPermissionsAction,
      'provisioningState': ?provisioningState,
      'scriptLevel': ?scriptLevel,
      'scriptUrl': ?scriptUrl,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      continueOnErrors: pulumi.decodeOptional(
        map['continueOnErrors'],
        pulumi.decodeBool,
      ),
      forceUpdateTag: pulumi.decodeOptional(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principalPermissionsAction: pulumi.decodeOptional(
        map['principalPermissionsAction'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scriptLevel: pulumi.decodeOptional(
        map['scriptLevel'],
        pulumi.decodeString,
      ),
      scriptUrl: pulumi.decodeOptional(map['scriptUrl'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
