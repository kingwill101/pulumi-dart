import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the Windows OS (i.e. NonSysprepped, SysprepRequested, SysprepApplied).
enum WindowsOsState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nonSysprepped("NonSysprepped"),
  sysprepRequested("SysprepRequested"),
  sysprepApplied("SysprepApplied");

  static WindowsOsState fromValue(String value) => switch (value) {
    "NonSysprepped" => .nonSysprepped,
    "SysprepRequested" => .sysprepRequested,
    "SysprepApplied" => .sysprepApplied,
    _ => throw ArgumentError('Unknown WindowsOsState value: $value'),
  };
}
