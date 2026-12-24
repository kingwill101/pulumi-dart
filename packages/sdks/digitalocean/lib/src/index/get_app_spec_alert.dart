// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_alert_destinations.dart';

class const GetAppSpecAlert({
  final pulumi.Input<GetAppSpecAlertDestinations?>? destinations,

  /// Determines whether or not the alert is disabled (default: `false`).
  final pulumi.Input<bool?>? disabled,

  /// The type of the alert to configure. Component app alert policies can be: `CPU_UTILIZATION`, `MEM_UTILIZATION`, or `RESTART_COUNT`.
  required final pulumi.Input<String> rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecAlertDestinations,
            Map<String, dynamic>
          >(destinations, (value) => value.toMap()),
      'disabled': ?disabled,
      'rule': rule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalObjectInput(
        map['destinations'],
        GetAppSpecAlertDestinations.fromMap,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      rule: pulumi.decodeInput(map['rule'], pulumi.decodeString),
    );
  }
}
