import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata used to render different experiences for resources of the same type; e.g. WorkflowApp is a kind of Microsoft.App/ContainerApps type. If supported, the resource provider must validate and persist this value.
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWorkflowapp("workflowapp");

  static Kind fromValue(String value) => switch (value) {
    "workflowapp" => .valueWorkflowapp,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
