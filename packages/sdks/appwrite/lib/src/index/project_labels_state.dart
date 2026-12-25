import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProjectLabels resources.
class const ProjectLabelsState({
  /// The project's labels, replacing any it has. Each is 1 to 36 letters and digits, and a project can have up to 1000. An empty set removes them all.
  final pulumi.Input<List<String>?>? labels,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': ?labels, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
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
