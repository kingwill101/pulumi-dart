import 'package:pulumi/pulumi.dart' as pulumi;

/// Restart policy for all containers within the container group.
/// - `Always` Always restart
/// - `OnFailure` Restart on failure
/// - `Never` Never restart
enum ContainerGroupRestartPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAlways("Always"),
  valueOnFailure("OnFailure"),
  valueNever("Never");

  static ContainerGroupRestartPolicy fromValue(String value) => switch (value) {
    "Always" => .valueAlways,
    "OnFailure" => .valueOnFailure,
    "Never" => .valueNever,
    _ => throw ArgumentError(
      'Unknown ContainerGroupRestartPolicy value: $value',
    ),
  };
}
