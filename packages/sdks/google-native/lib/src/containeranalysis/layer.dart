// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Layer holds metadata specific to a layer of a Docker image.
class const Layer({
  /// The recovered arguments to the Dockerfile directive.
  final pulumi.Input<String?>? arguments,

  /// The recovered Dockerfile directive used to construct this layer. See https://docs.docker.com/engine/reference/builder/ for more information.
  required final pulumi.Input<String> directive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arguments': ?arguments, 'directive': directive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        pulumi.decodeString,
      ),
      directive: pulumi.decodeInput(map['directive'], pulumi.decodeString),
    );
  }
}
