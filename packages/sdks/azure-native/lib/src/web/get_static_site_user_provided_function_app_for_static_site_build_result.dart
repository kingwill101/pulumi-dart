// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getStaticSiteUserProvidedFunctionAppForStaticSiteBuild.
class const GetStaticSiteUserProvidedFunctionAppForStaticSiteBuildResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The date and time on which the function app was registered with the static site.
  final String? createdOn,

  /// The region of the function app registered with the static site
  final String? functionAppRegion,

  /// The resource id of the function app registered with the static site
  final String? functionAppResourceId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdOn': ?createdOn,
      'functionAppRegion': ?functionAppRegion,
      'functionAppResourceId': ?functionAppResourceId,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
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
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      functionAppRegion: pulumi.decodeOptional(
        map['functionAppRegion'],
        pulumi.decodeString,
      ),
      functionAppResourceId: pulumi.decodeOptional(
        map['functionAppResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
