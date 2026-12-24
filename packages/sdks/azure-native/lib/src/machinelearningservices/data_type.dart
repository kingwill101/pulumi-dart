import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of data.
enum DataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  uriFile("uri_file"),
  uriFolder("uri_folder"),
  mltable("mltable");

  static DataType fromValue(String value) => switch (value) {
    "uri_file" => .uriFile,
    "uri_folder" => .uriFolder,
    "mltable" => .mltable,
    _ => throw ArgumentError('Unknown DataType value: $value'),
  };
}
