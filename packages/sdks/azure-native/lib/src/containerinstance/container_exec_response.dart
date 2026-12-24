// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The container execution command, for liveness or readiness probe
class const ContainerExecResponse({
  /// The commands to execute within the container.
  final pulumi.Input<List<String>?>? command,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'command': ?command};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      command: pulumi.decodeOptionalInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
