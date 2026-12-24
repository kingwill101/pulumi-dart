// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cspm_monitor_gcp_offering_native_cloud_connection_response.dart';

/// The CSPM monitoring for GCP offering
class const CspmMonitorGcpOfferingResponse({
  /// The offering description.
  required final pulumi.Input<String> description,

  /// The native cloud connection configuration
  final pulumi.Input<CspmMonitorGcpOfferingNativeCloudConnectionResponse?>?
  nativeCloudConnection,

  /// The type of the security offering.
  /// Expected value is 'CspmMonitorGcp'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'nativeCloudConnection':
          ?pulumi.Input.mapOptionalInputValue<
            CspmMonitorGcpOfferingNativeCloudConnectionResponse,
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
        CspmMonitorGcpOfferingNativeCloudConnectionResponse.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
