// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AlertNotificationRuleTrigger {
  /// Set of alert states that trigger the notifications. Valid values: `OK`, `WARNING`, `CRITICAL`, `NODATA`. Omit to trigger on any state.
  final pulumi.Input<List<String>?>? stateValues;

  /// Creates a new [AlertNotificationRuleTrigger].
  /// [stateValues] Set of alert states that trigger the notifications. Valid values: `OK`, `WARNING`, `CRITICAL`, `NODATA`. Omit to trigger on any state.
  const AlertNotificationRuleTrigger({
    this.stateValues,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stateValues': ?stateValues,
    };
  }

  factory AlertNotificationRuleTrigger.fromMap(Map<String, dynamic> map) {
    return AlertNotificationRuleTrigger(
      stateValues: (() { final guardedValue = map['stateValues']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
    );
  }
}
