import 'package:pulumi/pulumi.dart' as pulumi;

/// Function app runtime name. Available options: dotnet-isolated, node, java, powershell, python, custom
enum RuntimeName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dotnetIsolated("dotnet-isolated"),
  node("node"),
  java("java"),
  powershell("powershell"),
  python("python"),
  custom("custom");

  static RuntimeName fromValue(String value) => switch (value) {
    "dotnet-isolated" => .dotnetIsolated,
    "node" => .node,
    "java" => .java,
    "powershell" => .powershell,
    "python" => .python,
    "custom" => .custom,
    _ => throw ArgumentError('Unknown RuntimeName value: $value'),
  };
}
