// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseSourceConfigurationCrossRegionDataGuard({
  /// ARN of the source Autonomous Database.
  required final pulumi.Input<String> sourceAutonomousDatabaseArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceAutonomousDatabaseArn': sourceAutonomousDatabaseArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceAutonomousDatabaseArn: pulumi.decodeInput(
        map['sourceAutonomousDatabaseArn'],
        pulumi.decodeString,
      ),
    );
  }
}
