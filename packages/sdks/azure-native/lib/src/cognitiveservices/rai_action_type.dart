import 'package:pulumi/pulumi.dart' as pulumi;

/// The action types to apply to the content filters
enum RaiActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  bLOCKING("BLOCKING"),
  aNNOTATING("ANNOTATING"),
  hITL("HITL"),
  rETRY("RETRY");

  static RaiActionType fromValue(String value) => switch (value) {
    "None" => .none,
    "BLOCKING" => .bLOCKING,
    "ANNOTATING" => .aNNOTATING,
    "HITL" => .hITL,
    "RETRY" => .rETRY,
    _ => throw ArgumentError('Unknown RaiActionType value: $value'),
  };
}
