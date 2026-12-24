// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ContainerStateRunning is a running state of a container.
class const ContainerStateRunningPatch({
  /// Time at which the container was last (re-)started
  final pulumi.Input<String?>? startedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startedAt': ?startedAt};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startedAt: pulumi.decodeOptionalInput(
        map['startedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
