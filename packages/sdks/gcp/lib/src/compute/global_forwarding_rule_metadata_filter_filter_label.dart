// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalForwardingRuleMetadataFilterFilterLabel({
  /// Name of the metadata label. The length must be between
  /// 1 and 1024 characters, inclusive.
  required final pulumi.Input<String> name,

  /// The value that the label must match. The value has a maximum
  /// length of 1024 characters.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
