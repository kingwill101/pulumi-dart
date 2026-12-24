// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerTumblingWindowTriggerDependency({
  /// The offset of the dependency trigger. Must be in Timespan format (±hh:mm:ss) and must be a negative offset for a self dependency.
  final pulumi.Input<String?>? offset,

  /// The size of the dependency tumbling window. Must be in Timespan format (hh:mm:ss).
  final pulumi.Input<String?>? size,

  /// The dependency trigger name. If not specified, it will use self dependency.
  final pulumi.Input<String?>? triggerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offset': ?offset,
      'size': ?size,
      'triggerName': ?triggerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      triggerName: pulumi.decodeOptionalInput(
        map['triggerName'],
        pulumi.decodeString,
      ),
    );
  }
}
