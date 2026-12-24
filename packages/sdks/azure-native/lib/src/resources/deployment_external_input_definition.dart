// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment external input definition for parameterization.
class const DeploymentExternalInputDefinition({
  /// Configuration for the external input.
  final pulumi.Input<dynamic>? config,

  /// The kind of external input.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'config': ?config, 'kind': kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(map['config'], (value) => value),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
