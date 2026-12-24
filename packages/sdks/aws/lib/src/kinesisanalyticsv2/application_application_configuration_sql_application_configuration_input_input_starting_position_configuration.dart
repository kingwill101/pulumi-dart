// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputStartingPositionConfiguration({
  /// Starting position on the stream. Valid values: `LAST_STOPPED_POINT`, `NOW`, `TRIM_HORIZON`.
  final pulumi.Input<String?>? inputStartingPosition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inputStartingPosition': ?inputStartingPosition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputStartingPosition: pulumi.decodeOptionalInput(
        map['inputStartingPosition'],
        pulumi.decodeString,
      ),
    );
  }
}
