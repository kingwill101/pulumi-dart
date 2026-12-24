// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The content of an HL7v2 message in a structured format as specified by a schema.
class const SchematizedDataResponseHealthcareV1beta1({
  /// JSON output of the parser.
  required final pulumi.Input<String> data,

  /// The error output of the parser.
  required final pulumi.Input<String> error,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': data, 'error': error};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      error: pulumi.decodeInput(map['error'], pulumi.decodeString),
    );
  }
}
