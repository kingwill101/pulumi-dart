// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Record map for schema in azure monitor.
class const RecordMapResponse({
  /// Record Map Key.
  required final pulumi.Input<String> from,

  /// Record Map Value.
  required final pulumi.Input<String> to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'from': from, 'to': to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeInput(map['from'], pulumi.decodeString),
      to: pulumi.decodeInput(map['to'], pulumi.decodeString),
    );
  }
}
