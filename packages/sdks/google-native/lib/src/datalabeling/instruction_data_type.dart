import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The data type of this instruction.
enum InstructionDataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataTypeUnspecified("DATA_TYPE_UNSPECIFIED"),
  image("IMAGE"),
  video("VIDEO"),
  text("TEXT"),
  generalData("GENERAL_DATA");

  static InstructionDataType fromValue(String value) => switch (value) {
    "DATA_TYPE_UNSPECIFIED" => .dataTypeUnspecified,
    "IMAGE" => .image,
    "VIDEO" => .video,
    "TEXT" => .text,
    "GENERAL_DATA" => .generalData,
    _ => throw ArgumentError('Unknown InstructionDataType value: $value'),
  };
}
