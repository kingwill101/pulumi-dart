// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Literal input type.
class const LiteralJobInputResponse({
  /// Description for the input.
  final pulumi.Input<String?>? description,

  /// Enum to determine the Job Input Type.
  /// Expected value is 'literal'.
  required final pulumi.Input<String> jobInputType,

  /// [Required] Literal value for the input.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'jobInputType': jobInputType,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      jobInputType: pulumi.decodeInput(
        map['jobInputType'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
