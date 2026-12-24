// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_user_details_sqladmin_v1beta4.dart';
import 'user_dual_password_type_sqladmin_v1beta4.dart';
import 'user_password_validation_policy_sqladmin_v1beta4.dart';
import 'user_type_sqladmin_v1beta4.dart';

/// {@template pulumi_sqladmin_v1beta4_user_sqladmin_v1beta4_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_sqladmin_v1beta4_user_sqladmin_v1beta4_args_doc}
class const UserSqladminV1beta4Args({
  /// Dual password status for the user.
  final pulumi.Input<UserDualPasswordTypeSqladminV1beta4?>? dualPasswordType,

  /// This field is deprecated and will be removed from a future version of the API.
  final pulumi.Input<String?>? etag,

  /// Optional. The host from which the user can connect. For `insert` operations, host defaults to an empty string. For `update` operations, host is specified as part of the request URL. The host name cannot be updated after insertion. For a MySQL instance, it's required; for a PostgreSQL or SQL Server instance, it's optional.
  final pulumi.Input<String?>? host,

  /// The name of the Cloud SQL instance. This does not include the project ID. Can be omitted for *update* because it is already specified on the URL.
  required final pulumi.Input<String> instance,

  /// This is always `sql#user`.
  final pulumi.Input<String?>? kind,

  /// The name of the user in the Cloud SQL instance. Can be omitted for `update` because it is already specified in the URL.
  final pulumi.Input<String?>? name,

  /// The password for the user.
  final pulumi.Input<String?>? password,

  /// User level password validation policy.
  final pulumi.Input<UserPasswordValidationPolicySqladminV1beta4?>?
  passwordPolicy,

  /// The project ID of the project containing the Cloud SQL database. The Google apps domain is prefixed if applicable. Can be omitted for *update* because it is already specified on the URL.
  final pulumi.Input<String?>? project,
  final pulumi.Input<SqlServerUserDetailsSqladminV1beta4?>?
  sqlserverUserDetails,

  /// The user type. It determines the method to authenticate the user during login. The default is the database's built-in user type.
  final pulumi.Input<UserTypeSqladminV1beta4?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dualPasswordType':
          ?pulumi.Input.mapOptionalInputValue<
            UserDualPasswordTypeSqladminV1beta4,
            String
          >(dualPasswordType, (value) => value.wireValue),
      'etag': ?etag,
      'host': ?host,
      'instance': instance,
      'kind': ?kind,
      'name': ?name,
      'password': ?password,
      'passwordPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            UserPasswordValidationPolicySqladminV1beta4,
            Map<String, dynamic>
          >(passwordPolicy, (value) => value.toMap()),
      'project': ?project,
      'sqlserverUserDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SqlServerUserDetailsSqladminV1beta4,
            Map<String, dynamic>
          >(sqlserverUserDetails, (value) => value.toMap()),
      'type':
          ?pulumi.Input.mapOptionalInputValue<UserTypeSqladminV1beta4, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dualPasswordType: pulumi.decodeEnumOptionalInput(
        map['dualPasswordType'],
        UserDualPasswordTypeSqladminV1beta4.fromValue,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordPolicy: pulumi.decodeOptionalObjectInput(
        map['passwordPolicy'],
        UserPasswordValidationPolicySqladminV1beta4.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sqlserverUserDetails: pulumi.decodeOptionalObjectInput(
        map['sqlserverUserDetails'],
        SqlServerUserDetailsSqladminV1beta4.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        UserTypeSqladminV1beta4.fromValue,
      ),
    );
  }
}
