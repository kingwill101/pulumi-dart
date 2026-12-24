import 'package:pulumi/pulumi.dart' as pulumi;

/// The application source, what it affects, e.g. Assessments
enum ApplicationSourceResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  assessments("Assessments");

  static ApplicationSourceResourceType fromValue(String value) =>
      switch (value) {
        "Assessments" => .assessments,
        _ => throw ArgumentError(
          'Unknown ApplicationSourceResourceType value: $value',
        ),
      };
}
