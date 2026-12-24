// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlgorithmInferenceSpecificationContainerBaseModel({
  /// Name of the SageMaker AI Hub content.
  final pulumi.Input<String?>? hubContentName,

  /// Version of the SageMaker AI Hub content.
  final pulumi.Input<String?>? hubContentVersion,

  /// Recipe name associated with the base model.
  final pulumi.Input<String?>? recipeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubContentName': ?hubContentName,
      'hubContentVersion': ?hubContentVersion,
      'recipeName': ?recipeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubContentName: pulumi.decodeOptionalInput(
        map['hubContentName'],
        pulumi.decodeString,
      ),
      hubContentVersion: pulumi.decodeOptionalInput(
        map['hubContentVersion'],
        pulumi.decodeString,
      ),
      recipeName: pulumi.decodeOptionalInput(
        map['recipeName'],
        pulumi.decodeString,
      ),
    );
  }
}
