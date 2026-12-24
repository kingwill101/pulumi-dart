// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_server_user_details_response_sqladmin_v1beta4.dart';
import 'user_password_validation_policy_response_sqladmin_v1beta4.dart';

/// Result data returned by getUser.
class const GetUserSqladminV1beta4Result({
  /// Dual password status for the user.
  final String? dualPasswordType,

  /// This field is deprecated and will be removed from a future version of the API.
  final String? etag,

  /// Optional. The host from which the user can connect. For `insert` operations, host defaults to an empty string. For `update` operations, host is specified as part of the request URL. The host name cannot be updated after insertion. For a MySQL instance, it's required; for a PostgreSQL or SQL Server instance, it's optional.
  final String? host,

  /// The name of the Cloud SQL instance. This does not include the project ID. Can be omitted for *update* because it is already specified on the URL.
  final String? instance,

  /// This is always `sql#user`.
  final String? kind,

  /// The name of the user in the Cloud SQL instance. Can be omitted for `update` because it is already specified in the URL.
  final String? name,

  /// The password for the user.
  final String? password,

  /// User level password validation policy.
  final UserPasswordValidationPolicyResponseSqladminV1beta4? passwordPolicy,

  /// The project ID of the project containing the Cloud SQL database. The Google apps domain is prefixed if applicable. Can be omitted for *update* because it is already specified on the URL.
  final String? project,
  final SqlServerUserDetailsResponseSqladminV1beta4? sqlserverUserDetails,

  /// The user type. It determines the method to authenticate the user during login. The default is the database's built-in user type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dualPasswordType': ?dualPasswordType,
      'etag': ?etag,
      'host': ?host,
      'instance': ?instance,
      'kind': ?kind,
      'name': ?name,
      'password': ?password,
      'passwordPolicy': ?passwordPolicy?.toMap(),
      'project': ?project,
      'sqlserverUserDetails': ?sqlserverUserDetails?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dualPasswordType: pulumi.decodeOptional(
        map['dualPasswordType'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      passwordPolicy: pulumi.decodeNullableObject(
        map['passwordPolicy'],
        UserPasswordValidationPolicyResponseSqladminV1beta4.fromMap,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      sqlserverUserDetails: pulumi.decodeNullableObject(
        map['sqlserverUserDetails'],
        SqlServerUserDetailsResponseSqladminV1beta4.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
