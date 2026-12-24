// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification({
  /// Number of instances for the placement specification.
  required final pulumi.Input<int> instanceCount,

  /// Ultra server ID.
  final pulumi.Input<String?>? ultraServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': instanceCount,
      'ultraServerId': ?ultraServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      ultraServerId: pulumi.decodeOptionalInput(
        map['ultraServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
