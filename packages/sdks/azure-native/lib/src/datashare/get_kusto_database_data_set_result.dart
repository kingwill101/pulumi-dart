// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getKustoDatabaseDataSet.
class const GetKustoDatabaseDataSetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Unique id for identifying a data set resource
  final String? dataSetId,

  /// The resource id of the azure resource
  final String? id,

  /// Kind of data set.
  /// Expected value is 'KustoDatabase'.
  final String? kind,

  /// Resource id of the kusto database.
  final String? kustoDatabaseResourceId,

  /// Location of the kusto cluster.
  final String? location,

  /// Name of the azure resource
  final String? name,

  /// Provisioning state of the kusto database data set.
  final String? provisioningState,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// Type of the azure resource
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataSetId': ?dataSetId,
      'id': ?id,
      'kind': ?kind,
      'kustoDatabaseResourceId': ?kustoDatabaseResourceId,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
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
      dataSetId: pulumi.decodeOptional(map['dataSetId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      kustoDatabaseResourceId: pulumi.decodeOptional(
        map['kustoDatabaseResourceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
