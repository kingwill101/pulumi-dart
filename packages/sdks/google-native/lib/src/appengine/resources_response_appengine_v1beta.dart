// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_response_appengine_v1beta.dart';

/// Machine resources for a version.
class const ResourcesResponseAppengineV1beta({
  /// Number of CPU cores needed.
  required final pulumi.Input<double> cpu,

  /// Disk size (GB) needed.
  required final pulumi.Input<double> diskGb,

  /// The name of the encryption key that is stored in Google Cloud KMS. Only should be used by Cloud Composer to encrypt the vm disk
  required final pulumi.Input<String> kmsKeyReference,

  /// Memory (GB) needed.
  required final pulumi.Input<double> memoryGb,

  /// User specified volumes.
  required final pulumi.Input<List<VolumeResponseAppengineV1beta>> volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'diskGb': diskGb,
      'kmsKeyReference': kmsKeyReference,
      'memoryGb': memoryGb,
      'volumes':
          pulumi.Input.mapInputValue<
            List<VolumeResponseAppengineV1beta>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeResponseAppengineV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
        (value) => pulumi.decodeObjectList(
          value,
          VolumeResponseAppengineV1beta.fromMap,
        ),
      ),
    );
  }
}
