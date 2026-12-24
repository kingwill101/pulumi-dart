// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SessionLoggerEventFilter({
  /// Block that specifies to monitor all events. Set to `{}` to monitor all events.
  final pulumi.Input<Map<String, dynamic>?>? all,

  /// List of specific events to monitor. Valid values include session events like `SessionStart`, `SessionEnd`, etc.
  final pulumi.Input<List<String>?>? includes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'all': ?all, 'includes': ?includes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(
        map['all'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
