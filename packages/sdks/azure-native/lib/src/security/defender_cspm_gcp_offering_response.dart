// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_cspm_gcp_offering_ciem_discovery_response.dart';
import 'defender_cspm_gcp_offering_data_sensitivity_discovery_response.dart';
import 'defender_cspm_gcp_offering_mdc_containers_agentless_discovery_k8_sresponse.dart';
import 'defender_cspm_gcp_offering_mdc_containers_image_assessment_response.dart';
import 'defender_cspm_gcp_offering_vm_scanners_response.dart';

/// The CSPM P1 for GCP offering
class const DefenderCspmGcpOfferingResponse({
  /// GCP Defenders CSPM Permissions Management OIDC (Open ID connect) connection configurations
  final pulumi.Input<DefenderCspmGcpOfferingCiemDiscoveryResponse?>?
  ciemDiscovery,

  /// The Microsoft Defender Data Sensitivity discovery configuration
  final pulumi.Input<DefenderCspmGcpOfferingDataSensitivityDiscoveryResponse?>?
  dataSensitivityDiscovery,

  /// The offering description.
  required final pulumi.Input<String> description,

  /// The Microsoft Defender Container agentless discovery configuration
  final pulumi.Input<
    DefenderCspmGcpOfferingMdcContainersAgentlessDiscoveryK8SResponse?
  >?
  mdcContainersAgentlessDiscoveryK8S,

  /// The Microsoft Defender Container image assessment configuration
  final pulumi.Input<
    DefenderCspmGcpOfferingMdcContainersImageAssessmentResponse?
  >?
  mdcContainersImageAssessment,

  /// The type of the security offering.
  /// Expected value is 'DefenderCspmGcp'.
  required final pulumi.Input<String> offeringType,

  /// The Microsoft Defender for CSPM VM scanning configuration
  final pulumi.Input<DefenderCspmGcpOfferingVmScannersResponse?>? vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciemDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingCiemDiscoveryResponse,
            Map<String, dynamic>
          >(ciemDiscovery, (value) => value.toMap()),
      'dataSensitivityDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingDataSensitivityDiscoveryResponse,
            Map<String, dynamic>
          >(dataSensitivityDiscovery, (value) => value.toMap()),
      'description': description,
      'mdcContainersAgentlessDiscoveryK8S':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingMdcContainersAgentlessDiscoveryK8SResponse,
            Map<String, dynamic>
          >(mdcContainersAgentlessDiscoveryK8S, (value) => value.toMap()),
      'mdcContainersImageAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingMdcContainersImageAssessmentResponse,
            Map<String, dynamic>
          >(mdcContainersImageAssessment, (value) => value.toMap()),
      'offeringType': offeringType,
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingVmScannersResponse,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciemDiscovery: pulumi.decodeOptionalObjectInput(
        map['ciemDiscovery'],
        DefenderCspmGcpOfferingCiemDiscoveryResponse.fromMap,
      ),
      dataSensitivityDiscovery: pulumi.decodeOptionalObjectInput(
        map['dataSensitivityDiscovery'],
        DefenderCspmGcpOfferingDataSensitivityDiscoveryResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      mdcContainersAgentlessDiscoveryK8S: pulumi.decodeOptionalObjectInput(
        map['mdcContainersAgentlessDiscoveryK8S'],
        DefenderCspmGcpOfferingMdcContainersAgentlessDiscoveryK8SResponse
            .fromMap,
      ),
      mdcContainersImageAssessment: pulumi.decodeOptionalObjectInput(
        map['mdcContainersImageAssessment'],
        DefenderCspmGcpOfferingMdcContainersImageAssessmentResponse.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderCspmGcpOfferingVmScannersResponse.fromMap,
      ),
    );
  }
}
