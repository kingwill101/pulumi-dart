// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Output for the task that validates connection to SQL DB and target server requirements
class const ConnectToTargetSqlDbTaskOutputResponse({
  /// Source databases as a map from database name to database id
  required final pulumi.Input<Map<String, String>> databases,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Target server brand version
  required final pulumi.Input<String> targetServerBrandVersion,

  /// Version of the target server
  required final pulumi.Input<String> targetServerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases': databases,
      'id': id,
      'targetServerBrandVersion': targetServerBrandVersion,
      'targetServerVersion': targetServerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      targetServerBrandVersion: pulumi.decodeInput(
        map['targetServerBrandVersion'],
        pulumi.decodeString,
      ),
      targetServerVersion: pulumi.decodeInput(
        map['targetServerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
