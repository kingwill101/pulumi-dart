// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MicrovmSource({
  /// The ID of a checkpoint to restore.
  final pulumi.Input<String?>? checkpointId,

  /// The OCI reference of the workload container image, such as `docker.io/library/nginx:latest`.
  final pulumi.Input<String?>? ociRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'checkpointId': ?checkpointId, 'ociRef': ?ociRef};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkpointId: pulumi.decodeOptionalInput(
        map['checkpointId'],
        pulumi.decodeString,
      ),
      ociRef: pulumi.decodeOptionalInput(map['ociRef'], pulumi.decodeString),
    );
  }
}
