import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsConfigTargetProjects({
  /// The project IDs. Format {project}.
  final pulumi.Input<List<String>?>? projectIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectIds': ?projectIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectIds: pulumi.decodeOptionalInput(
        map['projectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
