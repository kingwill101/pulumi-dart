// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_response.dart';

/// Machine resources for a version.
class const ResourcesResponse({
  /// Number of CPU cores needed.
  required final pulumi.Input<double> cpu,

  /// Disk size (GB) needed.
  required final pulumi.Input<double> diskGb,

  /// The name of the encryption key that is stored in Google Cloud KMS. Only should be used by Cloud Composer to encrypt the vm disk
  required final pulumi.Input<String> kmsKeyReference,

  /// Memory (GB) needed.
  required final pulumi.Input<double> memoryGb,

  /// User specified volumes.
  required final pulumi.Input<List<VolumeResponse>> volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'diskGb': diskGb,
      'kmsKeyReference': kmsKeyReference,
      'memoryGb': memoryGb,
      'volumes':
          pulumi.Input.mapInputValue<
            List<VolumeResponse>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<VolumeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      diskGb: pulumi.decodeInput(map['diskGb'], pulumi.decodeNumber),
      kmsKeyReference: pulumi.decodeInput(
        map['kmsKeyReference'],
        pulumi.decodeString,
      ),
      memoryGb: pulumi.decodeInput(map['memoryGb'], pulumi.decodeNumber),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeResponse.fromMap),
      ),
    );
  }
}
