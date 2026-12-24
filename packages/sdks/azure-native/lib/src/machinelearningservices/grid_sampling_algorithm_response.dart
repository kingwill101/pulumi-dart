// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a Sampling Algorithm that exhaustively generates every value combination in the space
class const GridSamplingAlgorithmResponse({
  /// Expected value is 'Grid'.
  required final pulumi.Input<String> samplingAlgorithmType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'samplingAlgorithmType': samplingAlgorithmType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      samplingAlgorithmType: pulumi.decodeInput(
        map['samplingAlgorithmType'],
        pulumi.decodeString,
      ),
    );
  }
}
