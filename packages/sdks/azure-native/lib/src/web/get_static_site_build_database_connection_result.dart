// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'static_site_database_connection_configuration_file_overview_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStaticSiteBuildDatabaseConnection.
class const GetStaticSiteBuildDatabaseConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A list of configuration files associated with this database connection.
  final List<StaticSiteDatabaseConnectionConfigurationFileOverviewResponse>?
  configurationFiles,

  /// If present, the identity is used in conjunction with connection string to connect to the database. Use of the system-assigned managed identity is indicated with the string 'SystemAssigned', while use of a user-assigned managed identity is indicated with the resource id of the managed identity resource.
  final String? connectionIdentity,

  /// The connection string to use to connect to the database.
  final String? connectionString,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// The region of the database resource.
  final String? region,

  /// The resource id of the database.
  final String? resourceId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configurationFiles': ?switch (configurationFiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StaticSiteDatabaseConnectionConfigurationFileOverviewResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectionIdentity': ?connectionIdentity,
      'connectionString': ?connectionString,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'region': ?region,
      'resourceId': ?resourceId,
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
      configurationFiles: pulumi.decodeOptional(
        map['configurationFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          StaticSiteDatabaseConnectionConfigurationFileOverviewResponse.fromMap,
        ),
      ),
      connectionIdentity: pulumi.decodeOptional(
        map['connectionIdentity'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
