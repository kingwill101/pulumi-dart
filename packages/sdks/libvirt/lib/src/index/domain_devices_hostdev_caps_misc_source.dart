// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevCapsMiscSource({
  /// Defines character-specific attributes for the source of the miscellaneous capabilities.
  required final pulumi.Input<String> char,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'char': char};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(char: pulumi.decodeInput(map['char'], pulumi.decodeString));
  }
}
