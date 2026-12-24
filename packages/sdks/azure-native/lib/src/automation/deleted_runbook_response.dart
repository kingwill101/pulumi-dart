// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of deleted runbook.
class const DeletedRunbookResponse({
  /// Gets or sets the creation time.
  final pulumi.Input<String?>? creationTime,

  /// Gets or sets the last modified time.
  final pulumi.Input<String?>? deletionTime,

  /// The resource id.
  final pulumi.Input<String?>? id,

  /// Gets or sets the location of the resource.
  final pulumi.Input<String?>? location,

  /// Gets or sets name of the resource.
  final pulumi.Input<String?>? name,

  /// Gets or sets the Runbook Id.
  final pulumi.Input<String?>? runbookId,

  /// Type of the runbook.
  final pulumi.Input<String?>? runbookType,

  /// Gets or sets runtime of the runbook.
  final pulumi.Input<String?>? runtime,

  /// Environment of the runbook.
  final pulumi.Input<String?>? runtimeEnvironment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'deletionTime': ?deletionTime,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'runbookId': ?runbookId,
      'runbookType': ?runbookType,
      'runtime': ?runtime,
      'runtimeEnvironment': ?runtimeEnvironment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      deletionTime: pulumi.decodeOptionalInput(
        map['deletionTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      runbookId: pulumi.decodeOptionalInput(
        map['runbookId'],
        pulumi.decodeString,
      ),
      runbookType: pulumi.decodeOptionalInput(
        map['runbookType'],
        pulumi.decodeString,
      ),
      runtime: pulumi.decodeOptionalInput(map['runtime'], pulumi.decodeString),
      runtimeEnvironment: pulumi.decodeOptionalInput(
        map['runtimeEnvironment'],
        pulumi.decodeString,
      ),
    );
  }
}
