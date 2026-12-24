// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseSourceConfigurationDatabaseClone({
  /// Clone type.
  required final pulumi.Input<String> cloneType,

  /// ID of the source Autonomous Database.
  required final pulumi.Input<String> sourceAutonomousDatabaseId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloneType': cloneType,
      'sourceAutonomousDatabaseId': sourceAutonomousDatabaseId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloneType: pulumi.decodeInput(map['cloneType'], pulumi.decodeString),
      sourceAutonomousDatabaseId: pulumi.decodeInput(
        map['sourceAutonomousDatabaseId'],
        pulumi.decodeString,
      ),
    );
  }
}
