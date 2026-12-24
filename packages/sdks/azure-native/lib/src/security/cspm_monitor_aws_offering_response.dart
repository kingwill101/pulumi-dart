// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cspm_monitor_aws_offering_native_cloud_connection_response.dart';

/// The CSPM monitoring for AWS offering
class const CspmMonitorAwsOfferingResponse({
  /// The offering description.
  required final pulumi.Input<String> description,

  /// The native cloud connection configuration
  final pulumi.Input<CspmMonitorAwsOfferingNativeCloudConnectionResponse?>?
  nativeCloudConnection,

  /// The type of the security offering.
  /// Expected value is 'CspmMonitorAws'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'nativeCloudConnection':
          ?pulumi.Input.mapOptionalInputValue<
            CspmMonitorAwsOfferingNativeCloudConnectionResponse,
            Map<String, dynamic>
          >(nativeCloudConnection, (value) => value.toMap()),
      'offeringType': offeringType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      nativeCloudConnection: pulumi.decodeOptionalObjectInput(
        map['nativeCloudConnection'],
        CspmMonitorAwsOfferingNativeCloudConnectionResponse.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
