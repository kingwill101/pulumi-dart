// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Command describes a step performed as part of the build pipeline.
class const CommandResponseContaineranalysisV1alpha1({
  /// Command-line arguments used when executing this Command.
  required final pulumi.Input<List<String>> args,

  /// Working directory (relative to project source root) used when running this Command.
  required final pulumi.Input<String> dir,

  /// Environment variables set before running this Command.
  required final pulumi.Input<List<String>> env,

  /// Name of the command, as presented on the command line, or if the command is packaged as a Docker container, as presented to `docker pull`.
  required final pulumi.Input<String> name,

  /// The ID(s) of the Command(s) that this Command depends on.
  required final pulumi.Input<List<String>> waitFor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'dir': dir,
      'env': env,
      'name': name,
      'waitFor': waitFor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dir: pulumi.decodeInput(map['dir'], pulumi.decodeString),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      waitFor: pulumi.decodeInput(
        map['waitFor'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
