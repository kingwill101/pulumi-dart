// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Command describes a step performed as part of the build pipeline.
class const CommandContaineranalysisV1alpha1({
  /// Command-line arguments used when executing this Command.
  final pulumi.Input<List<String>?>? args,

  /// Working directory (relative to project source root) used when running this Command.
  final pulumi.Input<String?>? dir,

  /// Environment variables set before running this Command.
  final pulumi.Input<List<String>?>? env,

  /// Optional unique identifier for this Command, used in wait_for to reference this Command as a dependency.
  final pulumi.Input<String?>? id,

  /// Name of the command, as presented on the command line, or if the command is packaged as a Docker container, as presented to `docker pull`.
  final pulumi.Input<String?>? name,

  /// The ID(s) of the Command(s) that this Command depends on.
  final pulumi.Input<List<String>?>? waitFor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'dir': ?dir,
      'env': ?env,
      'id': ?id,
      'name': ?name,
      'waitFor': ?waitFor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dir: pulumi.decodeOptionalInput(map['dir'], pulumi.decodeString),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      waitFor: pulumi.decodeOptionalInput(
        map['waitFor'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
