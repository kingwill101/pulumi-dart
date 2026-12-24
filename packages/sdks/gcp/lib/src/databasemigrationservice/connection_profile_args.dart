// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_alloydb.dart';
import 'connection_profile_cloudsql.dart';
import 'connection_profile_mysql.dart';
import 'connection_profile_oracle.dart';
import 'connection_profile_postgresql.dart';

/// {@template pulumi_databasemigrationservice_connection_profile_connection_profile_args_doc}
/// The set of arguments for ConnectionProfile.
/// {@endtemplate}
/// {@macro pulumi_databasemigrationservice_connection_profile_connection_profile_args_doc}
class const ConnectionProfileArgs({
  /// Specifies required connection parameters, and the parameters required to create an AlloyDB destination cluster.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileAlloydb?>? alloydb,

  /// Specifies required connection parameters, and, optionally, the parameters required to create a Cloud SQL destination database instance.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileCloudsql?>? cloudsql,

  /// The ID of the connection profile.
  required final pulumi.Input<String> connectionProfileId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The connection profile display name.
  final pulumi.Input<String?>? displayName,

  /// The resource labels for connection profile to use to annotate any related underlying resources such as Compute Engine VMs.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where the connection profile should reside.
  final pulumi.Input<String?>? location,

  /// Specifies connection parameters required specifically for MySQL databases.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileMysql?>? mysql,

  /// Specifies connection parameters required specifically for Oracle databases.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileOracle?>? oracle,

  /// Specifies connection parameters required specifically for PostgreSQL databases.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfilePostgresql?>? postgresql,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The connection profile role.
  /// Possible values are: `SOURCE`, `DESTINATION`.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alloydb':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileAlloydb,
            Map<String, dynamic>
          >(alloydb, (value) => value.toMap()),
      'cloudsql':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileCloudsql,
            Map<String, dynamic>
          >(cloudsql, (value) => value.toMap()),
      'connectionProfileId': connectionProfileId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': ?location,
      'mysql':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileMysql,
            Map<String, dynamic>
          >(mysql, (value) => value.toMap()),
      'oracle':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileOracle,
            Map<String, dynamic>
          >(oracle, (value) => value.toMap()),
      'postgresql':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfilePostgresql,
            Map<String, dynamic>
          >(postgresql, (value) => value.toMap()),
      'project': ?project,
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alloydb: pulumi.decodeOptionalObjectInput(
        map['alloydb'],
        ConnectionProfileAlloydb.fromMap,
      ),
      cloudsql: pulumi.decodeOptionalObjectInput(
        map['cloudsql'],
        ConnectionProfileCloudsql.fromMap,
      ),
      connectionProfileId: pulumi.decodeInput(
        map['connectionProfileId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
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
        ConnectionProfileMysql.fromMap,
      ),
      oracle: pulumi.decodeOptionalObjectInput(
        map['oracle'],
        ConnectionProfileOracle.fromMap,
      ),
      postgresql: pulumi.decodeOptionalObjectInput(
        map['postgresql'],
        ConnectionProfilePostgresql.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
