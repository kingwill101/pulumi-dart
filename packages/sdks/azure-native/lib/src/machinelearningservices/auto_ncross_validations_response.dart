// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// N-Cross validations determined automatically.
class const AutoNCrossValidationsResponse({
  /// Determines how N-Cross validations value is determined.
  /// Expected value is 'Auto'.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(mode: pulumi.decodeInput(map['mode'], pulumi.decodeString));
  }
}
