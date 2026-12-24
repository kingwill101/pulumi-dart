import 'package:pulumi/pulumi.dart' as pulumi;

/// Set `Action` for [`StudyInstanceUID`, `SeriesInstanceUID`, `SOPInstanceUID`, and `MediaStorageSOPInstanceUID`](http://dicom.nema.org/medical/dicom/2018e/output/chtml/part06/chapter_6.html).
enum OptionsPrimaryIds(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  primaryIdsOptionUnspecified("PRIMARY_IDS_OPTION_UNSPECIFIED"),
  keep("KEEP"),
  regen("REGEN");

  static OptionsPrimaryIds fromValue(String value) => switch (value) {
    "PRIMARY_IDS_OPTION_UNSPECIFIED" => .primaryIdsOptionUnspecified,
    "KEEP" => .keep,
    "REGEN" => .regen,
    _ => throw ArgumentError('Unknown OptionsPrimaryIds value: $value'),
  };
}
