import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Data type must be specifed when user tries to import data.
enum GoogleCloudDatalabelingV1beta1InputConfigDataType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dataTypeUnspecified("DATA_TYPE_UNSPECIFIED"),
  image("IMAGE"),
  video("VIDEO"),
  text("TEXT"),
  generalData("GENERAL_DATA");

  static GoogleCloudDatalabelingV1beta1InputConfigDataType fromValue(
    String value,
  ) => switch (value) {
    "DATA_TYPE_UNSPECIFIED" => .dataTypeUnspecified,
    "IMAGE" => .image,
    "VIDEO" => .video,
    "TEXT" => .text,
    "GENERAL_DATA" => .generalData,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatalabelingV1beta1InputConfigDataType value: $value',
    ),
  };
}
