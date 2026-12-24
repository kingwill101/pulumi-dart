// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineDefinitionPipelineObjectField({
  /// Field identifier.
  required final pulumi.Input<String> key,

  /// Field value, expressed as the identifier of another object
  final pulumi.Input<String?>? refValue,

  /// Field value, expressed as a String.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'refValue': ?refValue,
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      refValue: pulumi.decodeOptionalInput(
        map['refValue'],
        pulumi.decodeString,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
