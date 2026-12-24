// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dynamic Configuration Properties
class const DynamicConfigurationVersionProperties({
  /// Values of configuration version
  required final pulumi.Input<String> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(values: pulumi.decodeInput(map['values'], pulumi.decodeString));
  }
}
