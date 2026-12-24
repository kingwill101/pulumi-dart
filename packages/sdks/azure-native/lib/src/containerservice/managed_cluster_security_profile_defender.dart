// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_security_profile_defender_security_monitoring.dart';

/// Microsoft Defender settings for the security profile.
class const ManagedClusterSecurityProfileDefender({
  /// Resource ID of the Log Analytics workspace to be associated with Microsoft Defender. When Microsoft Defender is enabled, this field is required and must be a valid workspace resource ID. When Microsoft Defender is disabled, leave the field empty.
  final pulumi.Input<String?>? logAnalyticsWorkspaceResourceId,

  /// Microsoft Defender threat detection for Cloud settings for the security profile.
  final pulumi.Input<ManagedClusterSecurityProfileDefenderSecurityMonitoring?>?
  securityMonitoring,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalyticsWorkspaceResourceId': ?logAnalyticsWorkspaceResourceId,
      'securityMonitoring':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterSecurityProfileDefenderSecurityMonitoring,
            Map<String, dynamic>
          >(securityMonitoring, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalyticsWorkspaceResourceId: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaceResourceId'],
        pulumi.decodeString,
      ),
      securityMonitoring: pulumi.decodeOptionalObjectInput(
        map['securityMonitoring'],
        ManagedClusterSecurityProfileDefenderSecurityMonitoring.fromMap,
      ),
    );
  }
}
