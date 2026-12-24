// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'idc_application_service_integration_s3_access_grants_read_write_access.dart';

class const IdcApplicationServiceIntegrationS3AccessGrants({
  /// S3 Access grants integration scope.
  final pulumi.Input<
    IdcApplicationServiceIntegrationS3AccessGrantsReadWriteAccess?
  >?
  readWriteAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readWriteAccess':
          ?pulumi.Input.mapOptionalInputValue<
            IdcApplicationServiceIntegrationS3AccessGrantsReadWriteAccess,
            Map<String, dynamic>
          >(readWriteAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readWriteAccess: pulumi.decodeOptionalObjectInput(
        map['readWriteAccess'],
        IdcApplicationServiceIntegrationS3AccessGrantsReadWriteAccess.fromMap,
      ),
    );
  }
}
