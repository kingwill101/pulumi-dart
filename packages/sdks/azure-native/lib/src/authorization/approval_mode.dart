import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of rule
enum ApprovalMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  singleStage("SingleStage"),
  serial("Serial"),
  parallel("Parallel"),
  noApproval("NoApproval");

  static ApprovalMode fromValue(String value) => switch (value) {
    "SingleStage" => .singleStage,
    "Serial" => .serial,
    "Parallel" => .parallel,
    "NoApproval" => .noApproval,
    _ => throw ArgumentError('Unknown ApprovalMode value: $value'),
  };
}
