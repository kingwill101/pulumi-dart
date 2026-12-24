import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Desired state of the file.
enum OSPolicyResourceFileResourceStateOsconfigV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  desiredStateUnspecified("DESIRED_STATE_UNSPECIFIED"),
  present("PRESENT"),
  absent("ABSENT"),
  contentsMatch("CONTENTS_MATCH");

  static OSPolicyResourceFileResourceStateOsconfigV1alpha fromValue(
    String value,
  ) => switch (value) {
    "DESIRED_STATE_UNSPECIFIED" => .desiredStateUnspecified,
    "PRESENT" => .present,
    "ABSENT" => .absent,
    "CONTENTS_MATCH" => .contentsMatch,
    _ => throw ArgumentError(
      'Unknown OSPolicyResourceFileResourceStateOsconfigV1alpha value: $value',
    ),
  };
}
