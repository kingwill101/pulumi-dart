import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_labels_project_labels_args_doc}
/// The set of arguments for ProjectLabels.
/// {@endtemplate}
/// {@macro pulumi_index_project_labels_project_labels_args_doc}
class const ProjectLabelsArgs({
  /// The project's labels, replacing any it has. Each is 1 to 36 letters and digits, and a project can have up to 1000. An empty set removes them all.
  required final pulumi.Input<List<String>> labels,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': labels, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
