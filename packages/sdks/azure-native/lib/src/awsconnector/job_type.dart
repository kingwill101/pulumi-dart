import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum JobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  oNETIME("ONE_TIME"),
  sCHEDULED("SCHEDULED");

  static JobType fromValue(String value) => switch (value) {
    "ONE_TIME" => .oNETIME,
    "SCHEDULED" => .sCHEDULED,
    _ => throw ArgumentError('Unknown JobType value: $value'),
  };
}
