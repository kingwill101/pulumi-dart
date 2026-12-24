// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyticsApplicationInputsStartingPositionConfiguration({
  /// Starting position on the stream. Valid values: `LAST_STOPPED_POINT`, `NOW`, `TRIM_HORIZON`.
  final pulumi.Input<String?>? startingPosition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startingPosition': ?startingPosition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startingPosition: pulumi.decodeOptionalInput(
        map['startingPosition'],
        pulumi.decodeString,
      ),
    );
  }
}
