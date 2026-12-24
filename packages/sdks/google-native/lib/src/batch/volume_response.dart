// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcsresponse.dart';
import 'nfsresponse.dart';

/// Volume describes a volume and parameters for it to be mounted to a VM.
class const VolumeResponse({
  /// Device name of an attached disk volume, which should align with a device_name specified by job.allocation_policy.instances[0].policy.disks[i].device_name or defined by the given instance template in job.allocation_policy.instances[0].instance_template.
  required final pulumi.Input<String> deviceName,

  /// A Google Cloud Storage (GCS) volume.
  required final pulumi.Input<GCSResponse> gcs,

  /// For Google Cloud Storage (GCS), mount options are the options supported by the gcsfuse tool (https://github.com/GoogleCloudPlatform/gcsfuse). For existing persistent disks, mount options provided by the mount command (https://man7.org/linux/man-pages/man8/mount.8.html) except writing are supported. This is due to restrictions of multi-writer mode (https://cloud.google.com/compute/docs/disks/sharing-disks-between-vms). For other attached disks and Network File System (NFS), mount options are these supported by the mount command (https://man7.org/linux/man-pages/man8/mount.8.html).
  required final pulumi.Input<List<String>> mountOptions,

  /// The mount path for the volume, e.g. /mnt/disks/share.
  required final pulumi.Input<String> mountPath,

  /// A Network File System (NFS) volume. For example, a Filestore file share.
  required final pulumi.Input<NFSResponse> nfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'gcs': pulumi.Input.mapInputValue<GCSResponse, Map<String, dynamic>>(
        gcs,
        (value) => value.toMap(),
      ),
      'mountOptions': mountOptions,
      'mountPath': mountPath,
      'nfs': pulumi.Input.mapInputValue<NFSResponse, Map<String, dynamic>>(
        nfs,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      gcs: pulumi.decodeObjectInput(map['gcs'], GCSResponse.fromMap),
      mountOptions: pulumi.decodeInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      nfs: pulumi.decodeObjectInput(map['nfs'], NFSResponse.fromMap),
    );
  }
}
