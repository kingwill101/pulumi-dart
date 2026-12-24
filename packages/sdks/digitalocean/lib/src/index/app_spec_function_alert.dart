// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_function_alert_destinations.dart';

class const AppSpecFunctionAlert({
  /// Specification for alert destination.
  final pulumi.Input<AppSpecFunctionAlertDestinations?>? destinations,

  /// Determines whether or not the alert is disabled (default: `false`).
  final pulumi.Input<bool?>? disabled,

  /// The operator to use. This is either of `GREATER_THAN` or `LESS_THAN`.
  required final pulumi.Input<String> operator,

  /// The type of the alert to configure. Component app alert policies can be: `CPU_UTILIZATION`, `MEM_UTILIZATION`, or `RESTART_COUNT`.
  required final pulumi.Input<String> rule,

  /// The threshold for the type of the warning.
  required final pulumi.Input<double> value,

  /// The time before alerts should be triggered. This is may be one of: `FIVE_MINUTES`, `TEN_MINUTES`, `THIRTY_MINUTES`, `ONE_HOUR`.
  required final pulumi.Input<String> window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionAlertDestinations,
            Map<String, dynamic>
          >(destinations, (value) => value.toMap()),
      'disabled': ?disabled,
      'operator': operator,
      'rule': rule,
      'value': value,
      'window': window,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalObjectInput(
        map['destinations'],
        AppSpecFunctionAlertDestinations.fromMap,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      rule: pulumi.decodeInput(map['rule'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
      window: pulumi.decodeInput(map['window'], pulumi.decodeString),
    );
  }
}
