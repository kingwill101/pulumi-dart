import 'package:pulumi/pulumi.dart' as pulumi;

/// The modality of the uploaded model, which automatically configures the distance measurement and feature normalization for the underlying example index and queries. If your model does not precisely fit one of these types, it is okay to choose the closest type.
enum GoogleCloudAiplatformV1beta1PresetsModality(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modalityUnspecified("MODALITY_UNSPECIFIED"),
  image("IMAGE"),
  text("TEXT"),
  tabular("TABULAR");

  static GoogleCloudAiplatformV1beta1PresetsModality fromValue(String value) =>
      switch (value) {
        "MODALITY_UNSPECIFIED" => .modalityUnspecified,
        "IMAGE" => .image,
        "TEXT" => .text,
        "TABULAR" => .tabular,
        _ => throw ArgumentError(
          'Unknown GoogleCloudAiplatformV1beta1PresetsModality value: $value',
        ),
      };
}
