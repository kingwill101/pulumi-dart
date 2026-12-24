// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigShuffleConfig({
  /// Shuffle seed.
  required final pulumi.Input<int> seed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'seed': seed};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(seed: pulumi.decodeInput(map['seed'], pulumi.decodeInt));
  }
}
