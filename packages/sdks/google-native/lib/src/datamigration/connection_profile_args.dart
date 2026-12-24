// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alloy_db_connection_profile.dart';
import 'cloud_sql_connection_profile.dart';
import 'connection_profile_provider.dart';
import 'connection_profile_state.dart';
import 'my_sql_connection_profile.dart';
import 'oracle_connection_profile.dart';
import 'postgre_sql_connection_profile.dart';

/// {@template pulumi_datamigration_v1_connection_profile_args_doc}
/// The set of arguments for ConnectionProfile.
/// {@endtemplate}
/// {@macro pulumi_datamigration_v1_connection_profile_args_doc}
class const ConnectionProfileArgs({
  /// An AlloyDB cluster connection profile.
  final pulumi.Input<AlloyDbConnectionProfile?>? alloydb,

  /// A CloudSQL database connection profile.
  final pulumi.Input<CloudSqlConnectionProfile?>? cloudsql,

  /// Required. The connection profile identifier.
  required final pulumi.Input<String> connectionProfileId,

  /// The connection profile display name.
  final pulumi.Input<String?>? displayName,

  /// The resource labels for connection profile to use to annotate any related underlying resources such as Compute Engine VMs. An object containing a list of "key": "value" pairs. Example: `{ "name": "wrench", "mass": "1.3kg", "count": "3" }`.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// A MySQL database connection profile.
  final pulumi.Input<MySqlConnectionProfile?>? mysql,

  /// The name of this connection profile resource in the form of projects/{project}/locations/{location}/connectionProfiles/{connectionProfile}.
  final pulumi.Input<String?>? name,

  /// An Oracle database connection profile.
  final pulumi.Input<OracleConnectionProfile?>? oracle,

  /// A PostgreSQL database connection profile.
  final pulumi.Input<PostgreSqlConnectionProfile?>? postgresql,
  final pulumi.Input<String?>? project,

  /// The database provider.
  final pulumi.Input<ConnectionProfileProvider?>? provider,

  /// Optional. A unique ID used to identify the request. If the server receives two requests with the same ID, then the second request is ignored. It is recommended to always set this value to a UUID. The ID must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). The maximum length is 40 characters.
  final pulumi.Input<String?>? requestId,

  /// Optional. Create the connection profile without validating it. The default is false. Only supported for Oracle connection profiles.
  final pulumi.Input<bool?>? skipValidation,

  /// The current connection profile state (e.g. DRAFT, READY, or FAILED).
  final pulumi.Input<ConnectionProfileState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alloydb':
          ?pulumi.Input.mapOptionalInputValue<
            AlloyDbConnectionProfile,
            Map<String, dynamic>
          >(alloydb, (value) => value.toMap()),
      'cloudsql':
          ?pulumi.Input.mapOptionalInputValue<
            CloudSqlConnectionProfile,
            Map<String, dynamic>
          >(cloudsql, (value) => value.toMap()),
      'connectionProfileId': connectionProfileId,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': ?location,
      'mysql':
          ?pulumi.Input.mapOptionalInputValue<
            MySqlConnectionProfile,
            Map<String, dynamic>
          >(mysql, (value) => value.toMap()),
      'name': ?name,
      'oracle':
          ?pulumi.Input.mapOptionalInputValue<
            OracleConnectionProfile,
            Map<String, dynamic>
          >(oracle, (value) => value.toMap()),
      'postgresql':
          ?pulumi.Input.mapOptionalInputValue<
            PostgreSqlConnectionProfile,
            Map<String, dynamic>
          >(postgresql, (value) => value.toMap()),
      'project': ?project,
      'provider':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileProvider,
            String
          >(provider, (value) => value.wireValue),
      'requestId': ?requestId,
      'skipValidation': ?skipValidation,
      'state':
          ?pulumi.Input.mapOptionalInputValue<ConnectionProfileState, String>(
            state,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alloydb: pulumi.decodeOptionalObjectInput(
        map['alloydb'],
        AlloyDbConnectionProfile.fromMap,
      ),
      cloudsql: pulumi.decodeOptionalObjectInput(
        map['cloudsql'],
        CloudSqlConnectionProfile.fromMap,
      ),
      connectionProfileId: pulumi.decodeInput(
        map['connectionProfileId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mysql: pulumi.decodeOptionalObjectInput(
        map['mysql'],
        MySqlConnectionProfile.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oracle: pulumi.decodeOptionalObjectInput(
        map['oracle'],
        OracleConnectionProfile.fromMap,
      ),
      postgresql: pulumi.decodeOptionalObjectInput(
        map['postgresql'],
        PostgreSqlConnectionProfile.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      provider: pulumi.decodeEnumOptionalInput(
        map['provider'],
        ConnectionProfileProvider.fromValue,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      skipValidation: pulumi.decodeOptionalInput(
        map['skipValidation'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        ConnectionProfileState.fromValue,
      ),
    );
  }
}
