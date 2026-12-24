// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateTemplateVolumeGcs({
  /// Name of the cloud storage bucket to back the volume. The resource service account must have permission to access the bucket.
  required final pulumi.Input<String> bucket,

  /// A list of flags to pass to the gcsfuse command for configuring this volume.
  /// Flags should be passed without leading dashes.
  final pulumi.Input<List<String>?>? mountOptions,

  /// If true, mount this volume as read-only in all mounts. If false, mount this volume as read-write.
  final pulumi.Input<bool?>? readOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'mountOptions': ?mountOptions,
      'readOnly': ?readOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
    );
  }
}
