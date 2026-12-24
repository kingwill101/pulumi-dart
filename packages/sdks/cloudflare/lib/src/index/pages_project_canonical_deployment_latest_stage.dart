// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PagesProjectCanonicalDeploymentLatestStage({
  /// When the stage ended.
  final pulumi.Input<String?>? endedOn,

  /// The current build stage.
  /// Available values: "queued", "initialize", "cloneRepo", "build", "deploy".
  final pulumi.Input<String?>? name,

  /// When the stage started.
  final pulumi.Input<String?>? startedOn,

  /// State of the current stage.
  /// Available values: "success", "idle", "active", "failure", "canceled", "skipped".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endedOn': ?endedOn,
      'name': ?name,
      'startedOn': ?startedOn,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endedOn: pulumi.decodeOptionalInput(map['endedOn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startedOn: pulumi.decodeOptionalInput(
        map['startedOn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
