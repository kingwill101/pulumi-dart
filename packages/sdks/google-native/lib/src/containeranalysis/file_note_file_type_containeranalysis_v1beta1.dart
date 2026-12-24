import 'package:pulumi/pulumi.dart' as pulumi;

/// This field provides information about the type of file identified
enum FileNoteFileTypeContaineranalysisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fileTypeUnspecified("FILE_TYPE_UNSPECIFIED"),
  source("SOURCE"),
  binary("BINARY"),
  archive("ARCHIVE"),
  application("APPLICATION"),
  audio("AUDIO"),
  image("IMAGE"),
  text("TEXT"),
  video("VIDEO"),
  documentation("DOCUMENTATION"),
  spdx("SPDX"),
  other("OTHER");

  static FileNoteFileTypeContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "FILE_TYPE_UNSPECIFIED" => .fileTypeUnspecified,
        "SOURCE" => .source,
        "BINARY" => .binary,
        "ARCHIVE" => .archive,
        "APPLICATION" => .application,
        "AUDIO" => .audio,
        "IMAGE" => .image,
        "TEXT" => .text,
        "VIDEO" => .video,
        "DOCUMENTATION" => .documentation,
        "SPDX" => .spdx,
        "OTHER" => .other,
        _ => throw ArgumentError(
          'Unknown FileNoteFileTypeContaineranalysisV1beta1 value: $value',
        ),
      };
}
