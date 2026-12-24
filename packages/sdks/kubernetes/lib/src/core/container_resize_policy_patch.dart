// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ContainerResizePolicy represents resource resize policy for the container.
class const ContainerResizePolicyPatch({
  /// Name of the resource to which this resource resize policy applies. Supported values: cpu, memory.
  final pulumi.Input<String?>? resourceName,

  /// Restart policy to apply when specified resource is resized. If not specified, it defaults to NotRequired.
  final pulumi.Input<String?>? restartPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceName': ?resourceName,
      'restartPolicy': ?restartPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      restartPolicy: pulumi.decodeOptionalInput(
        map['restartPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
