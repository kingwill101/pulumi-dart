// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineDefinitionParameterObjectAttribute({
  /// Field identifier.
  required final pulumi.Input<String> key,

  /// Field value, expressed as a String.
  required final pulumi.Input<String> stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'stringValue': stringValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
    );
  }
}
