// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMySQLServer.
class const GetMySQLServerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// mysql server edition.
  final String? edition,

  /// The list of errors.
  final List<ErrorResponse>? errors,

  /// The Server IP/host name.
  final List<String>? hostIp,

  /// The Server IP/host name.
  final String? hostName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Resource labels.
  final Map<String, String>? labels,

  /// discovery Machine Id
  final String? machineId,

  /// The mysql server version.
  final String? mysqlVersion,

  /// The name of the resource
  final String? name,

  /// The number of database.
  final double? numberOfDatabase,

  /// MySQL Server port number
  final String? portNumber,

  /// Gets or sets the provisioning state.
  final String? provisioningState,

  /// Time when mysql version support end.
  final String? supportEndIn,

  /// mysql version support status.
  final String? supportStatus,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'edition': ?edition,
      'errors': ?switch (errors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ErrorResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'hostIp': ?hostIp,
      'hostName': ?hostName,
      'id': ?id,
      'labels': ?labels,
      'machineId': ?machineId,
      'mysqlVersion': ?mysqlVersion,
      'name': ?name,
      'numberOfDatabase': ?numberOfDatabase,
      'portNumber': ?portNumber,
      'provisioningState': ?provisioningState,
      'supportEndIn': ?supportEndIn,
      'supportStatus': ?supportStatus,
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
      edition: pulumi.decodeOptional(map['edition'], pulumi.decodeString),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ErrorResponse.fromMap),
      ),
      hostIp: pulumi.decodeOptional(
        map['hostIp'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineId: pulumi.decodeOptional(map['machineId'], pulumi.decodeString),
      mysqlVersion: pulumi.decodeOptional(
        map['mysqlVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numberOfDatabase: pulumi.decodeOptional(
        map['numberOfDatabase'],
        pulumi.decodeNumber,
      ),
      portNumber: pulumi.decodeOptional(map['portNumber'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      supportEndIn: pulumi.decodeOptional(
        map['supportEndIn'],
        pulumi.decodeString,
      ),
      supportStatus: pulumi.decodeOptional(
        map['supportStatus'],
        pulumi.decodeString,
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
