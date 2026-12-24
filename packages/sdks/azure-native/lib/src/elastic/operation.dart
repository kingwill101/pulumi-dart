import 'package:pulumi/pulumi.dart' as pulumi;

/// The operation for the patch on the resource.
enum Operation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAddBegin("AddBegin"),
  valueAddComplete("AddComplete"),
  valueDeleteBegin("DeleteBegin"),
  valueDeleteComplete("DeleteComplete"),
  valueActive("Active");

  static Operation fromValue(String value) => switch (value) {
    "AddBegin" => .valueAddBegin,
    "AddComplete" => .valueAddComplete,
    "DeleteBegin" => .valueDeleteBegin,
    "DeleteComplete" => .valueDeleteComplete,
    "Active" => .valueActive,
    _ => throw ArgumentError('Unknown Operation value: $value'),
  };
}
