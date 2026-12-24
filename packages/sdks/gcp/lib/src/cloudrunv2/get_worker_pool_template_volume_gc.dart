// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerPoolTemplateVolumeGc({
  /// GCS Bucket name
  required final pulumi.Input<String> bucket,

  /// A list of flags to pass to the gcsfuse command for configuring this volume.
  /// Flags should be passed without leading dashes.
  required final pulumi.Input<List<String>> mountOptions,

  /// If true, mount the GCS bucket as read-only
  required final pulumi.Input<bool> readOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'mountOptions': mountOptions,
      'readOnly': readOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      mountOptions: pulumi.decodeInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
    );
  }
}
