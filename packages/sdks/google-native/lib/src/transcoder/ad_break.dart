// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ad break.
class const AdBreak({
  /// Start time in seconds for the ad break, relative to the output file timeline. The default is `0s`.
  final pulumi.Input<String?>? startTimeOffset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startTimeOffset': ?startTimeOffset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTimeOffset: pulumi.decodeOptionalInput(
        map['startTimeOffset'],
        pulumi.decodeString,
      ),
    );
  }
}
