// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set disk storage settings for SQL Server.
class const SqlStorageUpdateSettingsResponse({
  /// Disk configuration to apply to SQL Server.
  final pulumi.Input<String?>? diskConfigurationType,

  /// Virtual machine disk count.
  final pulumi.Input<int?>? diskCount,

  /// Device id of the first disk to be updated.
  final pulumi.Input<int?>? startingDeviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskConfigurationType': ?diskConfigurationType,
      'diskCount': ?diskCount,
      'startingDeviceId': ?startingDeviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskConfigurationType: pulumi.decodeOptionalInput(
        map['diskConfigurationType'],
        pulumi.decodeString,
      ),
      diskCount: pulumi.decodeOptionalInput(map['diskCount'], pulumi.decodeInt),
      startingDeviceId: pulumi.decodeOptionalInput(
        map['startingDeviceId'],
        pulumi.decodeInt,
      ),
    );
  }
}
