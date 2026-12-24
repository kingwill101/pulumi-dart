import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired state of this export. Setting this to values other than `ACTIVE` and `PAUSED` will result in an error.
enum ExportConfigDesiredState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  active("ACTIVE"),
  paused("PAUSED"),
  permissionDenied("PERMISSION_DENIED"),
  notFound("NOT_FOUND");

  static ExportConfigDesiredState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "ACTIVE" => .active,
    "PAUSED" => .paused,
    "PERMISSION_DENIED" => .permissionDenied,
    "NOT_FOUND" => .notFound,
    _ => throw ArgumentError('Unknown ExportConfigDesiredState value: $value'),
  };
}
