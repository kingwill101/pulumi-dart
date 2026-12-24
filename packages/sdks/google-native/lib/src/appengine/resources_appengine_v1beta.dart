// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_appengine_v1beta.dart';

/// Machine resources for a version.
class const ResourcesAppengineV1beta({
  /// Number of CPU cores needed.
  final pulumi.Input<double?>? cpu,

  /// Disk size (GB) needed.
  final pulumi.Input<double?>? diskGb,

  /// The name of the encryption key that is stored in Google Cloud KMS. Only should be used by Cloud Composer to encrypt the vm disk
  final pulumi.Input<String?>? kmsKeyReference,

  /// Memory (GB) needed.
  final pulumi.Input<double?>? memoryGb,

  /// User specified volumes.
  final pulumi.Input<List<VolumeAppengineV1beta>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': ?cpu,
      'diskGb': ?diskGb,
      'kmsKeyReference': ?kmsKeyReference,
      'memoryGb': ?memoryGb,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeAppengineV1beta>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeAppengineV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      diskGb: pulumi.decodeOptionalInput(map['diskGb'], pulumi.decodeNumber),
      kmsKeyReference: pulumi.decodeOptionalInput(
        map['kmsKeyReference'],
        pulumi.decodeString,
      ),
      memoryGb: pulumi.decodeOptionalInput(
        map['memoryGb'],
        pulumi.decodeNumber,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeAppengineV1beta.fromMap),
      ),
    );
  }
}
