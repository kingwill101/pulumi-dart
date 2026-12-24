// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouterNatLogConfig({
  /// Indicates whether or not to export logs.
  required final pulumi.Input<bool> enable,

  /// Specifies the desired filtering of logs on this NAT.
  /// Possible values are: `ERRORS_ONLY`, `TRANSLATIONS_ONLY`, `ALL`.
  required final pulumi.Input<String> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': enable, 'filter': filter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
    );
  }
}
