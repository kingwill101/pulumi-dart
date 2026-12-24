// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_cluster_update_definition_response.dart';
import 'compliance_security_profile_definition_response.dart';
import 'enhanced_security_monitoring_definition_response.dart';

/// Status of settings related to the Enhanced Security and Compliance Add-On.
class const EnhancedSecurityComplianceDefinitionResponse({
  /// Status of automated cluster updates feature.
  final pulumi.Input<AutomaticClusterUpdateDefinitionResponse?>?
  automaticClusterUpdate,

  /// Status of Compliance Security Profile feature.
  final pulumi.Input<ComplianceSecurityProfileDefinitionResponse?>?
  complianceSecurityProfile,

  /// Status of Enhanced Security Monitoring feature.
  final pulumi.Input<EnhancedSecurityMonitoringDefinitionResponse?>?
  enhancedSecurityMonitoring,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticClusterUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterUpdateDefinitionResponse,
            Map<String, dynamic>
          >(automaticClusterUpdate, (value) => value.toMap()),
      'complianceSecurityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ComplianceSecurityProfileDefinitionResponse,
            Map<String, dynamic>
          >(complianceSecurityProfile, (value) => value.toMap()),
      'enhancedSecurityMonitoring':
          ?pulumi.Input.mapOptionalInputValue<
            EnhancedSecurityMonitoringDefinitionResponse,
            Map<String, dynamic>
          >(enhancedSecurityMonitoring, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticClusterUpdate: pulumi.decodeOptionalObjectInput(
        map['automaticClusterUpdate'],
        AutomaticClusterUpdateDefinitionResponse.fromMap,
      ),
      complianceSecurityProfile: pulumi.decodeOptionalObjectInput(
        map['complianceSecurityProfile'],
        ComplianceSecurityProfileDefinitionResponse.fromMap,
      ),
      enhancedSecurityMonitoring: pulumi.decodeOptionalObjectInput(
        map['enhancedSecurityMonitoring'],
        EnhancedSecurityMonitoringDefinitionResponse.fromMap,
      ),
    );
  }
}
