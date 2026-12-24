// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_start_task_container_registry.dart';

class const GetPoolStartTaskContainer({
  /// The image to use to create the container in which the task will run.
  required final pulumi.Input<String> imageName,

  /// The same reference as `containerRegistries` block defined as follows.
  required final pulumi.Input<List<GetPoolStartTaskContainerRegistry>>
  registries,

  /// Additional options to the container create command.
  required final pulumi.Input<String> runOptions,

  /// A flag to indicate where the container task working directory is.
  required final pulumi.Input<String> workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': imageName,
      'registries':
          pulumi.Input.mapInputValue<
            List<GetPoolStartTaskContainerRegistry>,
            List<Map<String, dynamic>>
          >(
            registries,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolStartTaskContainerRegistry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runOptions': runOptions,
      'workingDirectory': workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      registries: pulumi.decodeInput(
        map['registries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolStartTaskContainerRegistry.fromMap,
        ),
      ),
      runOptions: pulumi.decodeInput(map['runOptions'], pulumi.decodeString),
      workingDirectory: pulumi.decodeInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
