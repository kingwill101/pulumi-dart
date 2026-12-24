// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workteam_worker_access_configuration_s3_presign.dart';

class const WorkteamWorkerAccessConfiguration({
  /// Defines any Amazon S3 resource constraints. see S3 Presign details below.
  final pulumi.Input<WorkteamWorkerAccessConfigurationS3Presign?>? s3Presign,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Presign':
          ?pulumi.Input.mapOptionalInputValue<
            WorkteamWorkerAccessConfigurationS3Presign,
            Map<String, dynamic>
          >(s3Presign, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Presign: pulumi.decodeOptionalObjectInput(
        map['s3Presign'],
        WorkteamWorkerAccessConfigurationS3Presign.fromMap,
      ),
    );
  }
}
