// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_containers_gcp_offering_data_pipeline_native_cloud_connection_response.dart';
import 'defender_for_containers_gcp_offering_mdc_containers_agentless_discovery_k8_sresponse.dart';
import 'defender_for_containers_gcp_offering_mdc_containers_image_assessment_response.dart';
import 'defender_for_containers_gcp_offering_native_cloud_connection_response.dart';
import 'defender_for_containers_gcp_offering_vm_scanners_response.dart';

/// The containers GCP offering
class const DefenderForContainersGcpOfferingResponse({
  /// The native cloud connection configuration
  final pulumi.Input<
    DefenderForContainersGcpOfferingDataPipelineNativeCloudConnectionResponse?
  >?
  dataPipelineNativeCloudConnection,

  /// The offering description.
  required final pulumi.Input<String> description,

  /// Is audit logs data collection enabled
  final pulumi.Input<bool?>? enableAuditLogsAutoProvisioning,

  /// Is Microsoft Defender for Cloud Kubernetes agent auto provisioning enabled
  final pulumi.Input<bool?>? enableDefenderAgentAutoProvisioning,

  /// Is Policy Kubernetes agent auto provisioning enabled
  final pulumi.Input<bool?>? enablePolicyAgentAutoProvisioning,

  /// The Microsoft Defender Container agentless discovery configuration
  final pulumi.Input<
    DefenderForContainersGcpOfferingMdcContainersAgentlessDiscoveryK8SResponse?
  >?
  mdcContainersAgentlessDiscoveryK8S,

  /// The Microsoft Defender Container image assessment configuration
  final pulumi.Input<
    DefenderForContainersGcpOfferingMdcContainersImageAssessmentResponse?
  >?
  mdcContainersImageAssessment,

  /// The native cloud connection configuration
  final pulumi.Input<
    DefenderForContainersGcpOfferingNativeCloudConnectionResponse?
  >?
  nativeCloudConnection,

  /// The type of the security offering.
  /// Expected value is 'DefenderForContainersGcp'.
  required final pulumi.Input<String> offeringType,

  /// The Microsoft Defender for Container K8s VM host scanning configuration
  final pulumi.Input<DefenderForContainersGcpOfferingVmScannersResponse?>?
  vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPipelineNativeCloudConnection':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersGcpOfferingDataPipelineNativeCloudConnectionResponse,
            Map<String, dynamic>
          >(dataPipelineNativeCloudConnection, (value) => value.toMap()),
      'description': description,
      'enableAuditLogsAutoProvisioning': ?enableAuditLogsAutoProvisioning,
      'enableDefenderAgentAutoProvisioning':
          ?enableDefenderAgentAutoProvisioning,
      'enablePolicyAgentAutoProvisioning': ?enablePolicyAgentAutoProvisioning,
      'mdcContainersAgentlessDiscoveryK8S':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersGcpOfferingMdcContainersAgentlessDiscoveryK8SResponse,
            Map<String, dynamic>
          >(mdcContainersAgentlessDiscoveryK8S, (value) => value.toMap()),
      'mdcContainersImageAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersGcpOfferingMdcContainersImageAssessmentResponse,
            Map<String, dynamic>
          >(mdcContainersImageAssessment, (value) => value.toMap()),
      'nativeCloudConnection':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersGcpOfferingNativeCloudConnectionResponse,
            Map<String, dynamic>
          >(nativeCloudConnection, (value) => value.toMap()),
      'offeringType': offeringType,
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersGcpOfferingVmScannersResponse,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPipelineNativeCloudConnection: pulumi.decodeOptionalObjectInput(
        map['dataPipelineNativeCloudConnection'],
        DefenderForContainersGcpOfferingDataPipelineNativeCloudConnectionResponse
            .fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enableAuditLogsAutoProvisioning: pulumi.decodeOptionalInput(
        map['enableAuditLogsAutoProvisioning'],
        pulumi.decodeBool,
      ),
      enableDefenderAgentAutoProvisioning: pulumi.decodeOptionalInput(
        map['enableDefenderAgentAutoProvisioning'],
        pulumi.decodeBool,
      ),
      enablePolicyAgentAutoProvisioning: pulumi.decodeOptionalInput(
        map['enablePolicyAgentAutoProvisioning'],
        pulumi.decodeBool,
      ),
      mdcContainersAgentlessDiscoveryK8S: pulumi.decodeOptionalObjectInput(
        map['mdcContainersAgentlessDiscoveryK8S'],
        DefenderForContainersGcpOfferingMdcContainersAgentlessDiscoveryK8SResponse
            .fromMap,
      ),
      mdcContainersImageAssessment: pulumi.decodeOptionalObjectInput(
        map['mdcContainersImageAssessment'],
        DefenderForContainersGcpOfferingMdcContainersImageAssessmentResponse
            .fromMap,
      ),
      nativeCloudConnection: pulumi.decodeOptionalObjectInput(
        map['nativeCloudConnection'],
        DefenderForContainersGcpOfferingNativeCloudConnectionResponse.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderForContainersGcpOfferingVmScannersResponse.fromMap,
      ),
    );
  }
}
