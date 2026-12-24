import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to indicate where the container task working directory is. The default is 'taskWorkingDirectory'.
enum ContainerWorkingDirectory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  taskWorkingDirectory("TaskWorkingDirectory"),
  containerImageDefault("ContainerImageDefault");

  static ContainerWorkingDirectory fromValue(String value) => switch (value) {
    "TaskWorkingDirectory" => .taskWorkingDirectory,
    "ContainerImageDefault" => .containerImageDefault,
    _ => throw ArgumentError('Unknown ContainerWorkingDirectory value: $value'),
  };
}
