// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getStaticSiteCustomDomain.
class const GetStaticSiteCustomDomainResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The date and time on which the custom domain was created for the static site.
  final String? createdOn,

  /// The domain name for the static site custom domain.
  final String? domainName,
  final String? errorMessage,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// The status of the custom domain
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The TXT record validation token
  final String? validationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdOn': ?createdOn,
      'domainName': ?domainName,
      'errorMessage': ?errorMessage,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'validationToken': ?validationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationToken: pulumi.decodeOptional(
        map['validationToken'],
        pulumi.decodeString,
      ),
    );
  }
}
