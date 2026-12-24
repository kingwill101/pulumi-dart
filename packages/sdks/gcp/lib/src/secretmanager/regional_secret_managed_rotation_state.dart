// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regional_secret_managed_rotation_cloud_sql_single_user_credentials.dart';
import 'regional_secret_managed_rotation_rotation.dart';

/// Input properties used for looking up and filtering RegionalSecretManagedRotation resources.
class const RegionalSecretManagedRotationState({
  /// The Cloud SQL single-user credentials to manage.
  /// Structure is documented below.
  final pulumi.Input<
    RegionalSecretManagedRotationCloudSqlSingleUserCredentials?
  >?
  cloudSqlSingleUserCredentials,

  /// The location of the regional secret. eg us-central1
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The rotation configuration of the regional secret.
  /// Structure is documented below.
  final pulumi.Input<List<RegionalSecretManagedRotationRotation>?>? rotations,

  /// The ID of the regional secret of type `CLOUD_SQL_DB_CREDENTIALS` to enable managed rotation for.
  final pulumi.Input<String?>? secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlSingleUserCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            RegionalSecretManagedRotationCloudSqlSingleUserCredentials,
            Map<String, dynamic>
          >(cloudSqlSingleUserCredentials, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'rotations':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionalSecretManagedRotationRotation>,
            List<Map<String, dynamic>>
          >(
            rotations,
            (value) =>
                pulumi.Input.encodeList<
                  RegionalSecretManagedRotationRotation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretId': ?secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlSingleUserCredentials: pulumi.decodeOptionalObjectInput(
        map['cloudSqlSingleUserCredentials'],
        RegionalSecretManagedRotationCloudSqlSingleUserCredentials.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rotations: pulumi.decodeOptionalInput(
        map['rotations'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionalSecretManagedRotationRotation.fromMap,
        ),
      ),
      secretId: pulumi.decodeOptionalInput(
        map['secretId'],
        pulumi.decodeString,
      ),
    );
  }
}
