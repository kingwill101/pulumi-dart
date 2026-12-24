import 'package:pulumi/pulumi.dart' as pulumi;

enum NodeGroupStatusComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  creating("CREATING"),
  deleting("DELETING"),
  invalid("INVALID"),
  ready("READY");

  static NodeGroupStatusComputeV1 fromValue(String value) => switch (value) {
    "CREATING" => .creating,
    "DELETING" => .deleting,
    "INVALID" => .invalid,
    "READY" => .ready,
    _ => throw ArgumentError('Unknown NodeGroupStatusComputeV1 value: $value'),
  };
}
