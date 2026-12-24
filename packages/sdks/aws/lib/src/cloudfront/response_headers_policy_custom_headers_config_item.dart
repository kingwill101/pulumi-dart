// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResponseHeadersPolicyCustomHeadersConfigItem({
  required final pulumi.Input<String> header,
  required final pulumi.Input<bool> override,

  /// The value for the HTTP response header.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header': header,
      'override': override,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeInput(map['header'], pulumi.decodeString),
      override: pulumi.decodeInput(map['override'], pulumi.decodeBool),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
