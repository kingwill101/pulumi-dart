// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regional_secret_managed_rotation_cloud_sql_single_user_credentials.dart';

/// {@template pulumi_secretmanager_regional_secret_managed_rotation_regional_secret_managed_rotation_args_doc}
/// The set of arguments for RegionalSecretManagedRotation.
/// {@endtemplate}
/// {@macro pulumi_secretmanager_regional_secret_managed_rotation_regional_secret_managed_rotation_args_doc}
class const RegionalSecretManagedRotationArgs({
  /// The Cloud SQL single-user credentials to manage.
  /// Structure is documented below.
  required final pulumi.Input<
    RegionalSecretManagedRotationCloudSqlSingleUserCredentials
  >
  cloudSqlSingleUserCredentials,

  /// The location of the regional secret. eg us-central1
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID of the regional secret of type `CLOUD_SQL_DB_CREDENTIALS` to enable managed rotation for.
  required final pulumi.Input<String> secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlSingleUserCredentials':
          pulumi.Input.mapInputValue<
            RegionalSecretManagedRotationCloudSqlSingleUserCredentials,
            Map<String, dynamic>
          >(cloudSqlSingleUserCredentials, (value) => value.toMap()),
      'location': location,
      'project': ?project,
      'secretId': secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlSingleUserCredentials: pulumi.decodeObjectInput(
        map['cloudSqlSingleUserCredentials'],
        RegionalSecretManagedRotationCloudSqlSingleUserCredentials.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
    );
  }
}
