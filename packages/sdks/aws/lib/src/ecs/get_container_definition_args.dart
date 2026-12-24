// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecs_get_container_definition_get_container_definition_args_doc}
/// Arguments for getContainerDefinition.
/// {@endtemplate}
/// {@macro pulumi_ecs_get_container_definition_get_container_definition_args_doc}
class const GetContainerDefinitionArgs({
  /// Name of the container definition
  required final pulumi.Input<String> containerName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the task definition which contains the container
  required final pulumi.Input<String> taskDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'region': ?region,
      'taskDefinition': taskDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      taskDefinition: pulumi.decodeInput(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
