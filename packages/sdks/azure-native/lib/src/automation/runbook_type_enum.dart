import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the type of the runbook.
enum RunbookTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  script("Script"),
  graph("Graph"),
  powerShellWorkflow("PowerShellWorkflow"),
  powerShell("PowerShell"),
  graphPowerShellWorkflow("GraphPowerShellWorkflow"),
  graphPowerShell("GraphPowerShell"),
  python2("Python2"),
  python3("Python3"),
  python("Python"),
  powerShell72("PowerShell72");

  static RunbookTypeEnum fromValue(String value) => switch (value) {
    "Script" => .script,
    "Graph" => .graph,
    "PowerShellWorkflow" => .powerShellWorkflow,
    "PowerShell" => .powerShell,
    "GraphPowerShellWorkflow" => .graphPowerShellWorkflow,
    "GraphPowerShell" => .graphPowerShell,
    "Python2" => .python2,
    "Python3" => .python3,
    "Python" => .python,
    "PowerShell72" => .powerShell72,
    _ => throw ArgumentError('Unknown RunbookTypeEnum value: $value'),
  };
}
