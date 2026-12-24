// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FormTypeModel({
  /// Smithy document that indicates the model of the API. Must be between the lengths 1 and 100,000 and be encoded as a smithy document.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> smithy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'smithy': smithy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(smithy: pulumi.decodeInput(map['smithy'], pulumi.decodeString));
  }
}
