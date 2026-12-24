// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_cspm_gcp_offering_ciem_discovery.dart';
import 'defender_cspm_gcp_offering_data_sensitivity_discovery.dart';
import 'defender_cspm_gcp_offering_mdc_containers_agentless_discovery_k8_s.dart';
import 'defender_cspm_gcp_offering_mdc_containers_image_assessment.dart';
import 'defender_cspm_gcp_offering_vm_scanners.dart';

/// The CSPM P1 for GCP offering
class const DefenderCspmGcpOffering({
  /// GCP Defenders CSPM Permissions Management OIDC (Open ID connect) connection configurations
  final pulumi.Input<DefenderCspmGcpOfferingCiemDiscovery?>? ciemDiscovery,

  /// The Microsoft Defender Data Sensitivity discovery configuration
  final pulumi.Input<DefenderCspmGcpOfferingDataSensitivityDiscovery?>?
  dataSensitivityDiscovery,

  /// The Microsoft Defender Container agentless discovery configuration
  final pulumi.Input<
    DefenderCspmGcpOfferingMdcContainersAgentlessDiscoveryK8S?
  >?
  mdcContainersAgentlessDiscoveryK8S,

  /// The Microsoft Defender Container image assessment configuration
  final pulumi.Input<DefenderCspmGcpOfferingMdcContainersImageAssessment?>?
  mdcContainersImageAssessment,

  /// The type of the security offering.
  /// Expected value is 'DefenderCspmGcp'.
  required final pulumi.Input<String> offeringType,

  /// The Microsoft Defender for CSPM VM scanning configuration
  final pulumi.Input<DefenderCspmGcpOfferingVmScanners?>? vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciemDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingCiemDiscovery,
            Map<String, dynamic>
          >(ciemDiscovery, (value) => value.toMap()),
      'dataSensitivityDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingDataSensitivityDiscovery,
            Map<String, dynamic>
          >(dataSensitivityDiscovery, (value) => value.toMap()),
      'mdcContainersAgentlessDiscoveryK8S':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingMdcContainersAgentlessDiscoveryK8S,
            Map<String, dynamic>
          >(mdcContainersAgentlessDiscoveryK8S, (value) => value.toMap()),
      'mdcContainersImageAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingMdcContainersImageAssessment,
            Map<String, dynamic>
          >(mdcContainersImageAssessment, (value) => value.toMap()),
      'offeringType': offeringType,
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmGcpOfferingVmScanners,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciemDiscovery: pulumi.decodeOptionalObjectInput(
        map['ciemDiscovery'],
        DefenderCspmGcpOfferingCiemDiscovery.fromMap,
      ),
      dataSensitivityDiscovery: pulumi.decodeOptionalObjectInput(
        map['dataSensitivityDiscovery'],
        DefenderCspmGcpOfferingDataSensitivityDiscovery.fromMap,
      ),
      mdcContainersAgentlessDiscoveryK8S: pulumi.decodeOptionalObjectInput(
        map['mdcContainersAgentlessDiscoveryK8S'],
        DefenderCspmGcpOfferingMdcContainersAgentlessDiscoveryK8S.fromMap,
      ),
      mdcContainersImageAssessment: pulumi.decodeOptionalObjectInput(
        map['mdcContainersImageAssessment'],
        DefenderCspmGcpOfferingMdcContainersImageAssessment.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderCspmGcpOfferingVmScanners.fromMap,
      ),
    );
  }
}
