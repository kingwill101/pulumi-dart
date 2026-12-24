// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_request_logging_response.dart';

/// Configuration related to monitoring project activity.
class const GoogleCloudIdentitytoolkitAdminV2MonitoringConfigResponse({
  /// Configuration for logging requests made to this project to Stackdriver Logging
  required final pulumi.Input<
    GoogleCloudIdentitytoolkitAdminV2RequestLoggingResponse
  >
  requestLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestLogging':
          pulumi.Input.mapInputValue<
            GoogleCloudIdentitytoolkitAdminV2RequestLoggingResponse,
            Map<String, dynamic>
          >(requestLogging, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestLogging: pulumi.decodeObjectInput(
        map['requestLogging'],
        GoogleCloudIdentitytoolkitAdminV2RequestLoggingResponse.fromMap,
      ),
    );
  }
}
