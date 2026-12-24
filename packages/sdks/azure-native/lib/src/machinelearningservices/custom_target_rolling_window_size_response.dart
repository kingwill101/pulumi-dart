// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomTargetRollingWindowSizeResponse({
  /// Target rolling windows size mode.
  /// Expected value is 'Custom'.
  required final pulumi.Input<String> mode,

  /// [Required] TargetRollingWindowSize value.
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
