import 'package:pulumi/pulumi.dart' as pulumi;

/// The paths which will be mounted to container task's container.
enum ContainerHostDataPath(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  shared("Shared"),
  startup("Startup"),
  vfsMounts("VfsMounts"),
  task("Task"),
  jobPrep("JobPrep"),
  applications("Applications");

  static ContainerHostDataPath fromValue(String value) => switch (value) {
    "Shared" => .shared,
    "Startup" => .startup,
    "VfsMounts" => .vfsMounts,
    "Task" => .task,
    "JobPrep" => .jobPrep,
    "Applications" => .applications,
    _ => throw ArgumentError('Unknown ContainerHostDataPath value: $value'),
  };
}
