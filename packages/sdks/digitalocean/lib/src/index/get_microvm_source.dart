// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmSource({
  /// The ID of the checkpoint the MicroVM was restored from.
  final pulumi.Input<String?>? checkpointId,

  /// The OCI reference of the workload container image.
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
