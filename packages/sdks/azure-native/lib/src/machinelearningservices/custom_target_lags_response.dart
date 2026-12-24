// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomTargetLagsResponse({
  /// Target lags selection modes.
  /// Expected value is 'Custom'.
  required final pulumi.Input<String> mode,

  /// [Required] Set target lags values.
  required final pulumi.Input<List<int>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
