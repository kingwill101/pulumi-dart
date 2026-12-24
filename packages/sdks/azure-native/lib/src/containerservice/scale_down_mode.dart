import 'package:pulumi/pulumi.dart' as pulumi;

/// The scale down mode to use when scaling the Agent Pool. This also effects the cluster autoscaler behavior. If not specified, it defaults to Delete.
enum ScaleDownMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDelete("Delete"),
  valueDeallocate("Deallocate");

  static ScaleDownMode fromValue(String value) => switch (value) {
    "Delete" => .valueDelete,
    "Deallocate" => .valueDeallocate,
    _ => throw ArgumentError('Unknown ScaleDownMode value: $value'),
  };
}
