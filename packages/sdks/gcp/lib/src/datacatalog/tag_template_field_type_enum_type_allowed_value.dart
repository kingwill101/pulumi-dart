// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TagTemplateFieldTypeEnumTypeAllowedValue({
  /// The display name of the enum value.
  required final pulumi.Input<String> displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'displayName': displayName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
    );
  }
}
