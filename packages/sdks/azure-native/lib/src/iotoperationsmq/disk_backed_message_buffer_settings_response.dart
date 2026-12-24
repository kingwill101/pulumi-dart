// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_claim_spec_response.dart';

/// DiskBackedMessageBufferSettings properties
class const DiskBackedMessageBufferSettingsResponse({
  /// Use the specified persistent volume claim template to mount a "generic ephemeral volume" for the message buffer. See &lt;https://kubernetes.io/docs/concepts/storage/ephemeral-volumes/#generic-ephemeral-volumes&gt; for details.
  final pulumi.Input<VolumeClaimSpecResponse?>? ephemeralVolumeClaimSpec,

  /// The max size of the message buffer on disk. If a PVC template is specified using one of ephemeralVolumeClaimSpec or persistentVolumeClaimSpec, then this size is used as the request and limit sizes of that template. If neither ephemeralVolumeClaimSpec nor persistentVolumeClaimSpec are specified, then an emptyDir volume is mounted with this size as its limit. See &lt;https://kubernetes.io/docs/concepts/storage/volumes/#emptydir&gt; for details.
  required final pulumi.Input<String> maxSize,

  /// Use the specified persistent volume claim template to mount a persistent volume for the message buffer.
  final pulumi.Input<VolumeClaimSpecResponse?>? persistentVolumeClaimSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ephemeralVolumeClaimSpec':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeClaimSpecResponse,
            Map<String, dynamic>
          >(ephemeralVolumeClaimSpec, (value) => value.toMap()),
      'maxSize': maxSize,
      'persistentVolumeClaimSpec':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeClaimSpecResponse,
            Map<String, dynamic>
          >(persistentVolumeClaimSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ephemeralVolumeClaimSpec: pulumi.decodeOptionalObjectInput(
        map['ephemeralVolumeClaimSpec'],
        VolumeClaimSpecResponse.fromMap,
      ),
      maxSize: pulumi.decodeInput(map['maxSize'], pulumi.decodeString),
      persistentVolumeClaimSpec: pulumi.decodeOptionalObjectInput(
        map['persistentVolumeClaimSpec'],
        VolumeClaimSpecResponse.fromMap,
      ),
    );
  }
}
