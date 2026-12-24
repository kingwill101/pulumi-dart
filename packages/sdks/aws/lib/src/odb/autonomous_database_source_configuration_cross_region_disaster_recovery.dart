// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseSourceConfigurationCrossRegionDisasterRecovery({
  /// Whether automatic backups are replicated.
  final pulumi.Input<bool?>? isReplicateAutomaticBackups,

  /// Remote disaster recovery type.
  required final pulumi.Input<String> remoteDisasterRecoveryType,

  /// ARN of the source Autonomous Database.
  required final pulumi.Input<String> sourceAutonomousDatabaseArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isReplicateAutomaticBackups': ?isReplicateAutomaticBackups,
      'remoteDisasterRecoveryType': remoteDisasterRecoveryType,
      'sourceAutonomousDatabaseArn': sourceAutonomousDatabaseArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isReplicateAutomaticBackups: pulumi.decodeOptionalInput(
        map['isReplicateAutomaticBackups'],
        pulumi.decodeBool,
      ),
      remoteDisasterRecoveryType: pulumi.decodeInput(
        map['remoteDisasterRecoveryType'],
        pulumi.decodeString,
      ),
      sourceAutonomousDatabaseArn: pulumi.decodeInput(
        map['sourceAutonomousDatabaseArn'],
        pulumi.decodeString,
      ),
    );
  }
}
