// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_api_management_source_response.dart';
import 'link_state_response.dart';
import 'system_data_response.dart';

/// Result data returned by getApiSource.
class GetApiSourceResult {
  /// API source configuration for Azure API Management.
  final AzureApiManagementSourceResponse? azureApiManagementSource;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Indicates if the specification should be imported along with metadata.
  final String? importSpecification;

  /// The state of the API source link
  final LinkStateResponse? linkState;

  /// The name of the resource
  final String? name;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The target environment resource ID.
  final String? targetEnvironmentId;

  /// The target lifecycle stage.
  final String? targetLifecycleStage;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetApiSourceResult].
  /// [azureApiManagementSource] API source configuration for Azure API Management.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [importSpecification] Indicates if the specification should be imported along with metadata.
  /// [linkState] The state of the API source link
  /// [name] The name of the resource
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [targetEnvironmentId] The target environment resource ID.
  /// [targetLifecycleStage] The target lifecycle stage.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiManagementSource,
    this.azureApiVersion,
    this.id,
    String? importSpecification,
    this.linkState,
    this.name,
    this.systemData,
    this.targetEnvironmentId,
    this.targetLifecycleStage,
    this.type,
  }) : importSpecification = importSpecification ?? 'ondemand';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiManagementSource': ?azureApiManagementSource?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'importSpecification': ?importSpecification,
      'linkState': ?linkState?.toMap(),
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'targetEnvironmentId': ?targetEnvironmentId,
      'targetLifecycleStage': ?targetLifecycleStage,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiManagementSource: pulumi.decodeNullableObject(
        map['azureApiManagementSource'],
        AzureApiManagementSourceResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importSpecification: pulumi.decodeOptional(
        map['importSpecification'],
        pulumi.decodeString,
      ),
      linkState: pulumi.decodeNullableObject(
        map['linkState'],
        LinkStateResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetEnvironmentId: pulumi.decodeOptional(
        map['targetEnvironmentId'],
        pulumi.decodeString,
      ),
      targetLifecycleStage: pulumi.decodeOptional(
        map['targetLifecycleStage'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
