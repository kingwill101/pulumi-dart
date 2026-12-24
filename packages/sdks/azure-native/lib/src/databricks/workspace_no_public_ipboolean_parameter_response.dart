// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The value which should be used for this field.
class const WorkspaceNoPublicIPBooleanParameterResponse({
  /// The type of variable that this is
  final pulumi.Input<String?>? type,

  /// The value which should be used for this field.
  required final pulumi.Input<bool> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeBool),
    );
  }
}
