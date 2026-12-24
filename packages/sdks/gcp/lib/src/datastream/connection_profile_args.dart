// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_forward_ssh_connectivity.dart';
import 'connection_profile_gcs_profile.dart';
import 'connection_profile_mongodb_profile.dart';
import 'connection_profile_mysql_profile.dart';
import 'connection_profile_oracle_profile.dart';
import 'connection_profile_postgresql_profile.dart';
import 'connection_profile_private_connectivity.dart';
import 'connection_profile_salesforce_profile.dart';
import 'connection_profile_spanner_profile.dart';
import 'connection_profile_sql_server_profile.dart';

/// {@template pulumi_datastream_connection_profile_connection_profile_args_doc}
/// The set of arguments for ConnectionProfile.
/// {@endtemplate}
/// {@macro pulumi_datastream_connection_profile_connection_profile_args_doc}
class const ConnectionProfileArgs({
  /// BigQuery warehouse profile.
  final pulumi.Input<Map<String, dynamic>?>? bigqueryProfile,

  /// The connection profile identifier.
  required final pulumi.Input<String> connectionProfileId,

  /// Create the connection profile without validating it.
  final pulumi.Input<bool?>? createWithoutValidation,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Display name.
  required final pulumi.Input<String> displayName,

  /// Forward SSH tunnel connectivity.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileForwardSshConnectivity?>?
  forwardSshConnectivity,

  /// Cloud Storage bucket profile.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileGcsProfile?>? gcsProfile,

  /// Labels.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The name of the location this connection profile is located in.
  required final pulumi.Input<String> location,

  /// Configuration for connecting to a MongoDB database.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileMongodbProfile?>? mongodbProfile,

  /// MySQL database profile.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileMysqlProfile?>? mysqlProfile,

  /// Oracle database profile.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileOracleProfile?>? oracleProfile,

  /// PostgreSQL database profile.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfilePostgresqlProfile?>? postgresqlProfile,

  /// Private connectivity.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfilePrivateConnectivity?>?
  privateConnectivity,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// (Optional, Beta)
  /// Salesforce profile.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileSalesforceProfile?>? salesforceProfile,

  /// (Optional, Beta)
  /// Spanner profile.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileSpannerProfile?>? spannerProfile,

  /// SQL Server database profile.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileSqlServerProfile?>? sqlServerProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryProfile': ?bigqueryProfile,
      'connectionProfileId': connectionProfileId,
      'createWithoutValidation': ?createWithoutValidation,
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'forwardSshConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileForwardSshConnectivity,
            Map<String, dynamic>
          >(forwardSshConnectivity, (value) => value.toMap()),
      'gcsProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileGcsProfile,
            Map<String, dynamic>
          >(gcsProfile, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'mongodbProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileMongodbProfile,
            Map<String, dynamic>
          >(mongodbProfile, (value) => value.toMap()),
      'mysqlProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileMysqlProfile,
            Map<String, dynamic>
          >(mysqlProfile, (value) => value.toMap()),
      'oracleProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileOracleProfile,
            Map<String, dynamic>
          >(oracleProfile, (value) => value.toMap()),
      'postgresqlProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfilePostgresqlProfile,
            Map<String, dynamic>
          >(postgresqlProfile, (value) => value.toMap()),
      'privateConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfilePrivateConnectivity,
            Map<String, dynamic>
          >(privateConnectivity, (value) => value.toMap()),
      'project': ?project,
      'salesforceProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileSalesforceProfile,
            Map<String, dynamic>
          >(salesforceProfile, (value) => value.toMap()),
      'spannerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileSpannerProfile,
            Map<String, dynamic>
          >(spannerProfile, (value) => value.toMap()),
      'sqlServerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileSqlServerProfile,
            Map<String, dynamic>
          >(sqlServerProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryProfile: pulumi.decodeOptionalInput(
        map['bigqueryProfile'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      connectionProfileId: pulumi.decodeInput(
        map['connectionProfileId'],
        pulumi.decodeString,
      ),
      createWithoutValidation: pulumi.decodeOptionalInput(
        map['createWithoutValidation'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      forwardSshConnectivity: pulumi.decodeOptionalObjectInput(
        map['forwardSshConnectivity'],
        ConnectionProfileForwardSshConnectivity.fromMap,
      ),
      gcsProfile: pulumi.decodeOptionalObjectInput(
        map['gcsProfile'],
        ConnectionProfileGcsProfile.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      mongodbProfile: pulumi.decodeOptionalObjectInput(
        map['mongodbProfile'],
        ConnectionProfileMongodbProfile.fromMap,
      ),
      mysqlProfile: pulumi.decodeOptionalObjectInput(
        map['mysqlProfile'],
        ConnectionProfileMysqlProfile.fromMap,
      ),
      oracleProfile: pulumi.decodeOptionalObjectInput(
        map['oracleProfile'],
        ConnectionProfileOracleProfile.fromMap,
      ),
      postgresqlProfile: pulumi.decodeOptionalObjectInput(
        map['postgresqlProfile'],
        ConnectionProfilePostgresqlProfile.fromMap,
      ),
      privateConnectivity: pulumi.decodeOptionalObjectInput(
        map['privateConnectivity'],
        ConnectionProfilePrivateConnectivity.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      salesforceProfile: pulumi.decodeOptionalObjectInput(
        map['salesforceProfile'],
        ConnectionProfileSalesforceProfile.fromMap,
      ),
      spannerProfile: pulumi.decodeOptionalObjectInput(
        map['spannerProfile'],
        ConnectionProfileSpannerProfile.fromMap,
      ),
      sqlServerProfile: pulumi.decodeOptionalObjectInput(
        map['sqlServerProfile'],
        ConnectionProfileSqlServerProfile.fromMap,
      ),
    );
  }
}
