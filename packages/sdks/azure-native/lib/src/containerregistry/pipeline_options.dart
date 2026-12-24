import 'package:pulumi/pulumi.dart' as pulumi;

enum PipelineOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOverwriteTags("OverwriteTags"),
  valueOverwriteBlobs("OverwriteBlobs"),
  valueDeleteSourceBlobOnSuccess("DeleteSourceBlobOnSuccess"),
  valueContinueOnErrors("ContinueOnErrors");

  static PipelineOptions fromValue(String value) => switch (value) {
    "OverwriteTags" => .valueOverwriteTags,
    "OverwriteBlobs" => .valueOverwriteBlobs,
    "DeleteSourceBlobOnSuccess" => .valueDeleteSourceBlobOnSuccess,
    "ContinueOnErrors" => .valueContinueOnErrors,
    _ => throw ArgumentError('Unknown PipelineOptions value: $value'),
  };
}
