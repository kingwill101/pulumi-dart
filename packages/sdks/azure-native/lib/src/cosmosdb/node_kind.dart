import 'package:pulumi/pulumi.dart' as pulumi;

/// The node type deployed in the node group.
enum NodeKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueShard("Shard");

  static NodeKind fromValue(String value) => switch (value) {
    "Shard" => .valueShard,
    _ => throw ArgumentError('Unknown NodeKind value: $value'),
  };
}
