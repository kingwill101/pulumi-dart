// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainSysInfoSmbiosProcessorEntry({
  /// Specifies the file associated with the firmware configuration entry.
  final pulumi.Input<String?>? file,

  /// Defines the name of the firmware configuration entry.
  required final pulumi.Input<String> name,

  /// Sets the value for the firmware configuration entry.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'file': ?file, 'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
