// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_password_policy.dart';
import 'user_sql_server_user_detail.dart';

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// A list of database roles to be assigned to the user.
  /// This option is only available for MySQL 8+ and PostgreSQL instances. You
  /// can include predefined Cloud SQL roles, like cloudsqlsuperuser, or your
  /// own custom roles. Custom roles must be created in the database before
  /// you can assign them. You can create roles using the CREATE ROLE
  /// statement for both MySQL and PostgreSQL.
  /// **Note**: This property is write-only and will not be read from the API.
  /// **Caution**: Existing database roles will be overwriten with new values from this field.
  final pulumi.Input<List<String>?>? databaseRoles,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API. This is useful
  /// for Postgres, where users cannot be deleted from the API if they have been granted SQL roles.
  ///
  /// When set to "DELETE", deleting the resource is allowed.
  ///
  /// - - -
  final pulumi.Input<String?>? deletionPolicy,

  /// The host the user can connect from. This is only supported
  /// for BUILT_IN users in MySQL instances. Don't set this field for PostgreSQL and SQL Server instances.
  /// Can be an IP address. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? host,

  /// IAM email address for MySQL IAM database users.
  final pulumi.Input<String?>? iamEmail,

  /// The name of the Cloud SQL instance. Changing this
  /// forces a new resource to be created.
  final pulumi.Input<String?>? instance,

  /// The name of the user. Changing this forces a new resource
  /// to be created.
  final pulumi.Input<String?>? name,

  /// The password for the user. Can be updated. For Postgres
  /// instances this is a Required field, unless type is set to either CLOUD_IAM_USER
  /// or CLOUD_IAM_SERVICE_ACCOUNT. Don't set this field for CLOUD_IAM_USER
  /// and CLOUD_IAM_SERVICE_ACCOUNT user types for any Cloud SQL instance.
  final pulumi.Input<String?>? password,

  /// The password policy for the user. Only supported for creating MySQL and Postgres users. Structure is documented below.
  final pulumi.Input<UserPasswordPolicy?>? passwordPolicy,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The password for the user. Can be updated. For Postgres
  /// instances this is a Required field, unless type is set to either CLOUD_IAM_USER
  /// or CLOUD_IAM_SERVICE_ACCOUNT. Don't set this field for CLOUD_IAM_USER
  /// and CLOUD_IAM_SERVICE_ACCOUNT user types for any Cloud SQL instance.
  ///
  /// * &gt; **Note:** One of `value` or `valueWo` can only be set.
  final pulumi.Input<String?>? passwordWo,

  /// An integer value used to trigger an update for `passwordWo`. This property should be incremented when updating `passwordWo`. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_attributes.html#updating-write-only-attributes).
  final pulumi.Input<int?>? passwordWoVersion,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// (read only) SQL Server specific user details. Structure is documented below.
  final pulumi.Input<List<UserSqlServerUserDetail>?>? sqlServerUserDetails,

  /// The user type. It determines the method to authenticate the
  /// user during login. The default is the database's built-in user type. Flags
  /// include "BUILT_IN", "CLOUD_IAM_USER", "CLOUD_IAM_SERVICE_ACCOUNT", "CLOUD_IAM_GROUP",
  /// "CLOUD_IAM_GROUP_USER" and "CLOUD_IAM_GROUP_SERVICE_ACCOUNT" for
  /// [Postgres](https://cloud.google.com/sql/docs/postgres/admin-api/rest/v1beta4/users#sqlusertype)
  /// and [MySQL](https://cloud.google.com/sql/docs/mysql/admin-api/rest/v1beta4/users#sqlusertype),
  /// and "BUILT_IN" and "ENTRAID_USER" for [SQL Server](https://cloud.google.com/sql/docs/sqlserver/admin-api/rest/v1beta4/users#sqlusertype).
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseRoles': ?databaseRoles,
      'deletionPolicy': ?deletionPolicy,
      'host': ?host,
      'iamEmail': ?iamEmail,
      'instance': ?instance,
      'name': ?name,
      'password': ?password,
      'passwordPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            UserPasswordPolicy,
            Map<String, dynamic>
          >(passwordPolicy, (value) => value.toMap()),
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'project': ?project,
      'sqlServerUserDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserSqlServerUserDetail>,
            List<Map<String, dynamic>>
          >(
            sqlServerUserDetails,
            (value) =>
                pulumi.Input.encodeList<
                  UserSqlServerUserDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseRoles: pulumi.decodeOptionalInput(
        map['databaseRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      iamEmail: pulumi.decodeOptionalInput(
        map['iamEmail'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordPolicy: pulumi.decodeOptionalObjectInput(
        map['passwordPolicy'],
        UserPasswordPolicy.fromMap,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sqlServerUserDetails: pulumi.decodeOptionalInput(
        map['sqlServerUserDetails'],
        (value) =>
            pulumi.decodeObjectList(value, UserSqlServerUserDetail.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
