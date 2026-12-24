// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_volume_bucket_get_volume_bucket_args_doc}
/// Arguments for getVolumeBucket.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_volume_bucket_get_volume_bucket_args_doc}
class const GetVolumeBucketArgs({
  /// The name of the NetApp Volume Bucket.
  required final pulumi.Input<String> name,

  /// The ARM ID of the parent NetApp Volume.
  required final pulumi.Input<String> netappVolumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'netappVolumeId': netappVolumeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      netappVolumeId: pulumi.decodeInput(
        map['netappVolumeId'],
        pulumi.decodeString,
      ),
    );
  }
}
