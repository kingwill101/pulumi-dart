// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_eligibility_info_response.dart';

/// Login level output for the task that validates connection to SQL Server and also validates source server requirements
class const ConnectToSourceSqlServerTaskOutputLoginLevelResponse({
  /// The default database for the login.
  required final pulumi.Input<String> defaultDatabase,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// The state of the login.
  required final pulumi.Input<bool> isEnabled,

  /// The type of login.
  required final pulumi.Input<String> loginType,

  /// Information about eligibility of login for migration.
  required final pulumi.Input<MigrationEligibilityInfoResponse>
  migrationEligibility,

  /// Login name.
  required final pulumi.Input<String> name,

  /// Type of result - database level or task level
  /// Expected value is 'LoginLevelOutput'.
  required final pulumi.Input<String> resultType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDatabase': defaultDatabase,
      'id': id,
      'isEnabled': isEnabled,
      'loginType': loginType,
      'migrationEligibility':
          pulumi.Input.mapInputValue<
            MigrationEligibilityInfoResponse,
            Map<String, dynamic>
          >(migrationEligibility, (value) => value.toMap()),
      'name': name,
      'resultType': resultType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDatabase: pulumi.decodeInput(
        map['defaultDatabase'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      loginType: pulumi.decodeInput(map['loginType'], pulumi.decodeString),
      migrationEligibility: pulumi.decodeObjectInput(
        map['migrationEligibility'],
        MigrationEligibilityInfoResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
    );
  }
}
