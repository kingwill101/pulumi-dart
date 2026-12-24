import 'package:pulumi/pulumi.dart' as pulumi;

/// The lifecycle type of the session pool.
enum LifecycleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTimed("Timed"),
  valueOnContainerExit("OnContainerExit");

  static LifecycleType fromValue(String value) => switch (value) {
    "Timed" => .valueTimed,
    "OnContainerExit" => .valueOnContainerExit,
    _ => throw ArgumentError('Unknown LifecycleType value: $value'),
  };
}
