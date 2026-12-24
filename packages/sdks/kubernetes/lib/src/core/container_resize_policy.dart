// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ContainerResizePolicy represents resource resize policy for the container.
class const ContainerResizePolicy({
  /// Name of the resource to which this resource resize policy applies. Supported values: cpu, memory.
  required final pulumi.Input<String> resourceName,

  /// Restart policy to apply when specified resource is resized. If not specified, it defaults to NotRequired.
  required final pulumi.Input<String> restartPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceName': resourceName,
      'restartPolicy': restartPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      restartPolicy: pulumi.decodeInput(
        map['restartPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
