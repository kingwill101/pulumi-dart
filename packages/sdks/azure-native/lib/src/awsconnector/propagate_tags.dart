import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether to propagate the tags from the task definition to the task. If no value is specified, the tags aren't propagated. Tags can only be propagated to the task during task creation. To add tags to a task after task creation, use the [TagResource](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_TagResource.html) API action. The default is ``NONE``.
enum PropagateTags(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sERVICE("SERVICE"),
  tASKDEFINITION("TASK_DEFINITION");

  static PropagateTags fromValue(String value) => switch (value) {
    "SERVICE" => .sERVICE,
    "TASK_DEFINITION" => .tASKDEFINITION,
    _ => throw ArgumentError('Unknown PropagateTags value: $value'),
  };
}
