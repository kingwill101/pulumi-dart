// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cspm_monitor_gcp_offering_native_cloud_connection.dart';

/// The CSPM monitoring for GCP offering
class const CspmMonitorGcpOffering({
  /// The native cloud connection configuration
  final pulumi.Input<CspmMonitorGcpOfferingNativeCloudConnection?>?
  nativeCloudConnection,

  /// The type of the security offering.
  /// Expected value is 'CspmMonitorGcp'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nativeCloudConnection':
          ?pulumi.Input.mapOptionalInputValue<
            CspmMonitorGcpOfferingNativeCloudConnection,
            Map<String, dynamic>
          >(nativeCloudConnection, (value) => value.toMap()),
      'offeringType': offeringType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nativeCloudConnection: pulumi.decodeOptionalObjectInput(
        map['nativeCloudConnection'],
        CspmMonitorGcpOfferingNativeCloudConnection.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
