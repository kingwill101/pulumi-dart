import 'package:pulumi/pulumi.dart' as pulumi;

/// The segment reference scheme for a `DASH` manifest. The default is `SEGMENT_LIST`.
enum DashConfigSegmentReferenceScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  segmentReferenceSchemeUnspecified("SEGMENT_REFERENCE_SCHEME_UNSPECIFIED"),
  segmentList("SEGMENT_LIST"),
  segmentTemplateNumber("SEGMENT_TEMPLATE_NUMBER");

  static DashConfigSegmentReferenceScheme fromValue(String value) =>
      switch (value) {
        "SEGMENT_REFERENCE_SCHEME_UNSPECIFIED" =>
          .segmentReferenceSchemeUnspecified,
        "SEGMENT_LIST" => .segmentList,
        "SEGMENT_TEMPLATE_NUMBER" => .segmentTemplateNumber,
        _ => throw ArgumentError(
          'Unknown DashConfigSegmentReferenceScheme value: $value',
        ),
      };
}
