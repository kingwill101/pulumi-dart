// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'admin_credentials.dart';

/// Migration secret parameters.
class const MigrationSecretParameters({
  /// Credentials of administrator users for source and target servers.
  required final pulumi.Input<AdminCredentials> adminCredentials,

  /// Gets or sets the name of the user for the source server. This user doesn't need to be an administrator.
  final pulumi.Input<String?>? sourceServerUsername,

  /// Gets or sets the name of the user for the target server. This user doesn't need to be an administrator.
  final pulumi.Input<String?>? targetServerUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminCredentials':
          pulumi.Input.mapInputValue<AdminCredentials, Map<String, dynamic>>(
            adminCredentials,
            (value) => value.toMap(),
          ),
      'sourceServerUsername': ?sourceServerUsername,
      'targetServerUsername': ?targetServerUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminCredentials: pulumi.decodeObjectInput(
        map['adminCredentials'],
        AdminCredentials.fromMap,
      ),
      sourceServerUsername: pulumi.decodeOptionalInput(
        map['sourceServerUsername'],
        pulumi.decodeString,
      ),
      targetServerUsername: pulumi.decodeOptionalInput(
        map['targetServerUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
