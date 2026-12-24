// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autonomous_database_properties_connection_string_all_connection_string.dart';
import 'autonomous_database_properties_connection_string_profile.dart';

class const AutonomousDatabasePropertiesConnectionString({
  /// A list of all connection strings that can be used to connect to the
  /// Autonomous Database.
  final pulumi.Input<
    List<AutonomousDatabasePropertiesConnectionStringAllConnectionString>?
  >?
  allConnectionStrings,

  /// The database service provides the least level of resources to each SQL
  /// statement, but supports the most number of concurrent SQL statements.
  final pulumi.Input<String?>? dedicated,

  /// The database service provides the highest level of resources to each SQL
  /// statement.
  final pulumi.Input<String?>? high,

  /// The database service provides the least level of resources to each SQL
  /// statement.
  final pulumi.Input<String?>? low,

  /// The database service provides a lower level of resources to each SQL
  /// statement.
  final pulumi.Input<String?>? medium,

  /// A list of connection string profiles to allow clients to group, filter, and
  /// select values based on the structured metadata.
  final pulumi.Input<
    List<AutonomousDatabasePropertiesConnectionStringProfile>?
  >?
  profiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allConnectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AutonomousDatabasePropertiesConnectionStringAllConnectionString
            >,
            List<Map<String, dynamic>>
          >(
            allConnectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  AutonomousDatabasePropertiesConnectionStringAllConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dedicated': ?dedicated,
      'high': ?high,
      'low': ?low,
      'medium': ?medium,
      'profiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutonomousDatabasePropertiesConnectionStringProfile>,
            List<Map<String, dynamic>>
          >(
            profiles,
            (value) =>
                pulumi.Input.encodeList<
                  AutonomousDatabasePropertiesConnectionStringProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allConnectionStrings: pulumi.decodeOptionalInput(
        map['allConnectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          AutonomousDatabasePropertiesConnectionStringAllConnectionString
              .fromMap,
        ),
      ),
      dedicated: pulumi.decodeOptionalInput(
        map['dedicated'],
        pulumi.decodeString,
      ),
      high: pulumi.decodeOptionalInput(map['high'], pulumi.decodeString),
      low: pulumi.decodeOptionalInput(map['low'], pulumi.decodeString),
      medium: pulumi.decodeOptionalInput(map['medium'], pulumi.decodeString),
      profiles: pulumi.decodeOptionalInput(
        map['profiles'],
        (value) => pulumi.decodeObjectList(
          value,
          AutonomousDatabasePropertiesConnectionStringProfile.fromMap,
        ),
      ),
    );
  }
}
