// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getAzureADAdministrator.
class const GetAzureADAdministratorResult({
  /// Type of the sever administrator.
  final String? administratorType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The resource id of the identity used for AAD Authentication.
  final String? identityResourceId,

  /// Login name of the server administrator.
  final String? login,

  /// The name of the resource
  final String? name,

  /// SID (object ID) of the server administrator.
  final String? sid,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Tenant ID of the administrator.
  final String? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorType': ?administratorType,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identityResourceId': ?identityResourceId,
      'login': ?login,
      'name': ?name,
      'sid': ?sid,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorType: pulumi.decodeOptional(
        map['administratorType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityResourceId: pulumi.decodeOptional(
        map['identityResourceId'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeOptional(map['login'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sid: pulumi.decodeOptional(map['sid'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
