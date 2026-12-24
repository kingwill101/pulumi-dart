import 'package:pulumi/pulumi.dart' as pulumi;

/// PersonalDesktopAssignment type for HostPool.
enum PersonalDesktopAssignmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutomatic("Automatic"),
  valueDirect("Direct");

  static PersonalDesktopAssignmentType fromValue(String value) =>
      switch (value) {
        "Automatic" => .valueAutomatic,
        "Direct" => .valueDirect,
        _ => throw ArgumentError(
          'Unknown PersonalDesktopAssignmentType value: $value',
        ),
      };
}
