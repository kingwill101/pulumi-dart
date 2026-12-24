// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertNotificationRuleTrigger({
  /// Set of alert states that trigger the notifications. Valid values: `OK`, `WARNING`, `CRITICAL`, `NODATA`. Omit to trigger on any state.
  final pulumi.Input<List<String>?>? stateValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'stateValues': ?stateValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stateValues: pulumi.decodeOptionalInput(
        map['stateValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
