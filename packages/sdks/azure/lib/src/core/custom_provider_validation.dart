// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomProviderValidation({
  /// The endpoint where the validation specification is located.
  required final pulumi.Input<String> specification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'specification': specification};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specification: pulumi.decodeInput(
        map['specification'],
        pulumi.decodeString,
      ),
    );
  }
}
