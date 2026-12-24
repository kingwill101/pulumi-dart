// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSecurityConnector.
class const GetSecurityConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The security connector environment data.
  final dynamic environmentData,

  /// The multi cloud resource's cloud name.
  final String? environmentName,

  /// Entity tag is used for comparing two or more entities from the same requested resource.
  final String? etag,

  /// The multi cloud resource identifier (account id in case of AWS connector, project number in case of GCP connector).
  final String? hierarchyIdentifier,

  /// The date on which the trial period will end, if applicable. Trial period exists for 30 days after upgrading to payed offerings.
  final String? hierarchyIdentifierTrialEndDate,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of the resource
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// A collection of offerings for the security connector.
  final List<dynamic>? offerings,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'environmentData': ?environmentData,
      'environmentName': ?environmentName,
      'etag': ?etag,
      'hierarchyIdentifier': ?hierarchyIdentifier,
      'hierarchyIdentifierTrialEndDate': ?hierarchyIdentifierTrialEndDate,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'offerings': ?offerings,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      environmentData: pulumi.decodeOptional(
        map['environmentData'],
        (value) => value,
      ),
      environmentName: pulumi.decodeOptional(
        map['environmentName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hierarchyIdentifier: pulumi.decodeOptional(
        map['hierarchyIdentifier'],
        pulumi.decodeString,
      ),
      hierarchyIdentifierTrialEndDate: pulumi.decodeOptional(
        map['hierarchyIdentifierTrialEndDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offerings: pulumi.decodeOptional(
        map['offerings'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
