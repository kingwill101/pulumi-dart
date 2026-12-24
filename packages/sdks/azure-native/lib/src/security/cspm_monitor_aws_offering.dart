// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cspm_monitor_aws_offering_native_cloud_connection.dart';

/// The CSPM monitoring for AWS offering
class const CspmMonitorAwsOffering({
  /// The native cloud connection configuration
  final pulumi.Input<CspmMonitorAwsOfferingNativeCloudConnection?>?
  nativeCloudConnection,

  /// The type of the security offering.
  /// Expected value is 'CspmMonitorAws'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nativeCloudConnection':
          ?pulumi.Input.mapOptionalInputValue<
            CspmMonitorAwsOfferingNativeCloudConnection,
            Map<String, dynamic>
          >(nativeCloudConnection, (value) => value.toMap()),
      'offeringType': offeringType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nativeCloudConnection: pulumi.decodeOptionalObjectInput(
        map['nativeCloudConnection'],
        CspmMonitorAwsOfferingNativeCloudConnection.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
