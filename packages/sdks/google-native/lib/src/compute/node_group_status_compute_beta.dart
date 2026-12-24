import 'package:pulumi/pulumi.dart' as pulumi;

enum NodeGroupStatusComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  creating("CREATING"),
  deleting("DELETING"),
  invalid("INVALID"),
  ready("READY");

  static NodeGroupStatusComputeBeta fromValue(String value) => switch (value) {
    "CREATING" => .creating,
    "DELETING" => .deleting,
    "INVALID" => .invalid,
    "READY" => .ready,
    _ => throw ArgumentError(
      'Unknown NodeGroupStatusComputeBeta value: $value',
    ),
  };
}
