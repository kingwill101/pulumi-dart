// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_periodic_export_config_start_time.dart';

class const InstancePeriodicExportConfig({
  /// Cloud Storage bucket URI for periodic export.
  /// Format: gs://{bucket_name}
  required final pulumi.Input<String> gcsUri,

  /// Name of the CMEK key in KMS.
  /// Format:
  /// projects/{project}/locations/{location}/keyRings/{key_ring}/cryptoKeys/{crypto_key}
  required final pulumi.Input<String> kmsKey,

  /// Time in UTC to start the periodic export job.
  /// Structure is documented below.
  required final pulumi.Input<InstancePeriodicExportConfigStartTime> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcsUri': gcsUri,
      'kmsKey': kmsKey,
      'startTime':
          pulumi.Input.mapInputValue<
            InstancePeriodicExportConfigStartTime,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcsUri: pulumi.decodeInput(map['gcsUri'], pulumi.decodeString),
      kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        InstancePeriodicExportConfigStartTime.fromMap,
      ),
    );
  }
}
