// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_isolation_priority.dart';

/// Standard options for isolating this app profile's traffic from other use cases.
class const StandardIsolation({
  /// The priority of requests sent using this app profile.
  final pulumi.Input<StandardIsolationPriority?>? priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'priority':
          ?pulumi.Input.mapOptionalInputValue<
            StandardIsolationPriority,
            String
          >(priority, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeEnumOptionalInput(
        map['priority'],
        StandardIsolationPriority.fromValue,
      ),
    );
  }
}
