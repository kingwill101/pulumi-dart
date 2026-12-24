// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualGatewaySpecLoggingAccessLogFileFormatJson({
  /// Specified key for the JSON. Must be between 1 and 100 characters in length.
  required final pulumi.Input<String> key,

  /// Specified value for the JSON. Must be between 1 and 100 characters in length.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
