// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_databases_autonomous_database_property_connection_string_all_connection_string.dart';
import 'get_autonomous_databases_autonomous_database_property_connection_string_profile.dart';

class const GetAutonomousDatabasesAutonomousDatabasePropertyConnectionString({
  /// A list of all connection strings that can be used to connect to the
  /// Autonomous Database.
  required final pulumi.Input<
    List<
      GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringAllConnectionString
    >
  >
  allConnectionStrings,

  /// The database service provides the least level of resources to each SQL
  /// statement, but supports the most number of concurrent SQL statements.
  required final pulumi.Input<String> dedicated,

  /// The database service provides the highest level of resources to each SQL
  /// statement.
  required final pulumi.Input<String> high,

  /// The database service provides the least level of resources to each SQL
  /// statement.
  required final pulumi.Input<String> low,

  /// The database service provides a lower level of resources to each SQL
  /// statement.
  required final pulumi.Input<String> medium,

  /// A list of connection string profiles to allow clients to group, filter, and
  /// select values based on the structured metadata.
  required final pulumi.Input<
    List<
      GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringProfile
    >
  >
  profiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allConnectionStrings':
          pulumi.Input.mapInputValue<
            List<
              GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringAllConnectionString
            >,
            List<Map<String, dynamic>>
          >(
            allConnectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringAllConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dedicated': dedicated,
      'high': high,
      'low': low,
      'medium': medium,
      'profiles':
          pulumi.Input.mapInputValue<
            List<
              GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringProfile
            >,
            List<Map<String, dynamic>>
          >(
            profiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allConnectionStrings: pulumi.decodeInput(
        map['allConnectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringAllConnectionString
              .fromMap,
        ),
      ),
      dedicated: pulumi.decodeInput(map['dedicated'], pulumi.decodeString),
      high: pulumi.decodeInput(map['high'], pulumi.decodeString),
      low: pulumi.decodeInput(map['low'], pulumi.decodeString),
      medium: pulumi.decodeInput(map['medium'], pulumi.decodeString),
      profiles: pulumi.decodeInput(
        map['profiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabasesAutonomousDatabasePropertyConnectionStringProfile
              .fromMap,
        ),
      ),
    );
  }
}
