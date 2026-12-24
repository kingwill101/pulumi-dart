// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomModelValidationMetric({
  /// Validation loss associated with the validator.
  required final pulumi.Input<double> validationLoss,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'validationLoss': validationLoss};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validationLoss: pulumi.decodeInput(
        map['validationLoss'],
        pulumi.decodeNumber,
      ),
    );
  }
}
