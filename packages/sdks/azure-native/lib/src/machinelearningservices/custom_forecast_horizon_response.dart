// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired maximum forecast horizon in units of time-series frequency.
class const CustomForecastHorizonResponse({
  /// Enum to determine forecast horizon selection mode.
  /// Expected value is 'Custom'.
  required final pulumi.Input<String> mode,

  /// [Required] Forecast horizon value.
  required final pulumi.Input<int> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeInt),
    );
  }
}
