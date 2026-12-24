import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of completion operation.
enum CompletionOperationTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDoNothing("DoNothing"),
  valueDeleteFile("DeleteFile"),
  valueMoveFile("MoveFile");

  static CompletionOperationTypes fromValue(String value) => switch (value) {
    "DoNothing" => .valueDoNothing,
    "DeleteFile" => .valueDeleteFile,
    "MoveFile" => .valueMoveFile,
    _ => throw ArgumentError('Unknown CompletionOperationTypes value: $value'),
  };
}
