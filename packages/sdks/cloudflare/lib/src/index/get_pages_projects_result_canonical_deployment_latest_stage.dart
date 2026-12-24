// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultCanonicalDeploymentLatestStage({
  /// When the stage ended.
  required final pulumi.Input<String> endedOn,

  /// The current build stage.
  /// Available values: "queued", "initialize", "cloneRepo", "build", "deploy".
  required final pulumi.Input<String> name,

  /// When the stage started.
  required final pulumi.Input<String> startedOn,

  /// State of the current stage.
  /// Available values: "success", "idle", "active", "failure", "canceled", "skipped".
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endedOn': endedOn,
      'name': name,
      'startedOn': startedOn,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endedOn: pulumi.decodeInput(map['endedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      startedOn: pulumi.decodeInput(map['startedOn'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
