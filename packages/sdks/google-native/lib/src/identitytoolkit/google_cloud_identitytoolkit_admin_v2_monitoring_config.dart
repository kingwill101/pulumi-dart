// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_request_logging.dart';

/// Configuration related to monitoring project activity.
class const GoogleCloudIdentitytoolkitAdminV2MonitoringConfig({
  /// Configuration for logging requests made to this project to Stackdriver Logging
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2RequestLogging?>?
  requestLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestLogging':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2RequestLogging,
            Map<String, dynamic>
          >(requestLogging, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestLogging: pulumi.decodeOptionalObjectInput(
        map['requestLogging'],
        GoogleCloudIdentitytoolkitAdminV2RequestLogging.fromMap,
      ),
    );
  }
}
