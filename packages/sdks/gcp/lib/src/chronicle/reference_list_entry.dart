// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReferenceListEntry({
  /// Required. The value of the entry. Maximum length is 512 characters.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(value: pulumi.decodeInput(map['value'], pulumi.decodeString));
  }
}
