// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmInferenceSpecificationContainerModelInput({
  /// Input configuration for the model.
  final pulumi.Input<String?>? dataInputConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataInputConfig': ?dataInputConfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataInputConfig: pulumi.decodeOptionalInput(
        map['dataInputConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
