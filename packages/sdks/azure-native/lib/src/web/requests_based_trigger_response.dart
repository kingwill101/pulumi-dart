// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Trigger based on total requests.
class const RequestsBasedTriggerResponse({
  /// Request Count.
  final pulumi.Input<int?>? count,

  /// Time interval.
  final pulumi.Input<String?>? timeInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'timeInterval': ?timeInterval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      timeInterval: pulumi.decodeOptionalInput(
        map['timeInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
