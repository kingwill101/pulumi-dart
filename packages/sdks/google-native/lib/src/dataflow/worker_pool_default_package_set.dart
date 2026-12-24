import 'package:pulumi/pulumi.dart' as pulumi;

/// The default package set to install. This allows the service to select a default set of packages which are useful to worker harnesses written in a particular language.
enum WorkerPoolDefaultPackageSet(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  defaultPackageSetUnknown("DEFAULT_PACKAGE_SET_UNKNOWN"),
  defaultPackageSetNone("DEFAULT_PACKAGE_SET_NONE"),
  defaultPackageSetJava("DEFAULT_PACKAGE_SET_JAVA"),
  defaultPackageSetPython("DEFAULT_PACKAGE_SET_PYTHON");

  static WorkerPoolDefaultPackageSet fromValue(String value) => switch (value) {
    "DEFAULT_PACKAGE_SET_UNKNOWN" => .defaultPackageSetUnknown,
    "DEFAULT_PACKAGE_SET_NONE" => .defaultPackageSetNone,
    "DEFAULT_PACKAGE_SET_JAVA" => .defaultPackageSetJava,
    "DEFAULT_PACKAGE_SET_PYTHON" => .defaultPackageSetPython,
    _ => throw ArgumentError(
      'Unknown WorkerPoolDefaultPackageSet value: $value',
    ),
  };
}
