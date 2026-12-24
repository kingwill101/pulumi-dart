// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'static_site_database_connection_configuration_file_overview_response.dart';

/// Static Site Database Connection overview.
class const DatabaseConnectionOverviewResponse({
  /// A list of configuration files associated with this database connection.
  required final pulumi.Input<
    List<StaticSiteDatabaseConnectionConfigurationFileOverviewResponse>
  >
  configurationFiles,

  /// If present, the identity is used in conjunction with connection string to connect to the database. Use of the system-assigned managed identity is indicated with the string 'SystemAssigned', while use of a user-assigned managed identity is indicated with the resource id of the managed identity resource.
  required final pulumi.Input<String> connectionIdentity,

  /// If present, the name of this database connection resource.
  required final pulumi.Input<String> name,

  /// The region of the database resource.
  required final pulumi.Input<String> region,

  /// The resource id of the database.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationFiles':
          pulumi.Input.mapInputValue<
            List<StaticSiteDatabaseConnectionConfigurationFileOverviewResponse>,
            List<Map<String, dynamic>>
          >(
            configurationFiles,
            (value) =>
                pulumi.Input.encodeList<
                  StaticSiteDatabaseConnectionConfigurationFileOverviewResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionIdentity': connectionIdentity,
      'name': name,
      'region': region,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationFiles: pulumi.decodeInput(
        map['configurationFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          StaticSiteDatabaseConnectionConfigurationFileOverviewResponse.fromMap,
        ),
      ),
      connectionIdentity: pulumi.decodeInput(
        map['connectionIdentity'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
