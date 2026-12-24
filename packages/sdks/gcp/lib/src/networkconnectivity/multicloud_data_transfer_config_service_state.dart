// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MulticloudDataTransferConfigServiceState({
  /// The time when the state becomes effective
  final pulumi.Input<String?>? effectiveTime,

  /// The state of the resource.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'effectiveTime': ?effectiveTime, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveTime: pulumi.decodeOptionalInput(
        map['effectiveTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
