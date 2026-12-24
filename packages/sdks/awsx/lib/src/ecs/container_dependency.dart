// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_dependency_condition.dart';

class const ContainerDependency({
  /// The condition that the other container must satisfy.
  required final pulumi.Input<ContainerDependencyCondition> condition,

  /// The name of the other container.
  required final pulumi.Input<String> containerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<ContainerDependencyCondition, String>(
            condition,
            (value) => value.wireValue,
          ),
      'containerName': containerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeEnumInput(
        map['condition'],
        ContainerDependencyCondition.fromValue,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
    );
  }
}
