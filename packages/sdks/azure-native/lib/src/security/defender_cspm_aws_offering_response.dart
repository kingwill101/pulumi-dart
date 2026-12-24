// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_cspm_aws_offering_ciem_response.dart';
import 'defender_cspm_aws_offering_data_sensitivity_discovery_response.dart';
import 'defender_cspm_aws_offering_databases_dspm_response.dart';
import 'defender_cspm_aws_offering_mdc_containers_agentless_discovery_k8_sresponse.dart';
import 'defender_cspm_aws_offering_mdc_containers_image_assessment_response.dart';
import 'defender_cspm_aws_offering_vm_scanners_response.dart';

/// The CSPM P1 for AWS offering
class const DefenderCspmAwsOfferingResponse({
  /// Defenders CSPM Permissions Management offering configurations
  final pulumi.Input<DefenderCspmAwsOfferingCiemResponse?>? ciem,

  /// The Microsoft Defender Data Sensitivity discovery configuration
  final pulumi.Input<DefenderCspmAwsOfferingDataSensitivityDiscoveryResponse?>?
  dataSensitivityDiscovery,

  /// The databases DSPM configuration
  final pulumi.Input<DefenderCspmAwsOfferingDatabasesDspmResponse?>?
  databasesDspm,

  /// The offering description.
  required final pulumi.Input<String> description,

  /// The Microsoft Defender container agentless discovery K8s configuration
  final pulumi.Input<
    DefenderCspmAwsOfferingMdcContainersAgentlessDiscoveryK8SResponse?
  >?
  mdcContainersAgentlessDiscoveryK8S,

  /// The Microsoft Defender container image assessment configuration
  final pulumi.Input<
    DefenderCspmAwsOfferingMdcContainersImageAssessmentResponse?
  >?
  mdcContainersImageAssessment,

  /// The type of the security offering.
  /// Expected value is 'DefenderCspmAws'.
  required final pulumi.Input<String> offeringType,

  /// The Microsoft Defender for CSPM offering VM scanning configuration
  final pulumi.Input<DefenderCspmAwsOfferingVmScannersResponse?>? vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciem':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingCiemResponse,
            Map<String, dynamic>
          >(ciem, (value) => value.toMap()),
      'dataSensitivityDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingDataSensitivityDiscoveryResponse,
            Map<String, dynamic>
          >(dataSensitivityDiscovery, (value) => value.toMap()),
      'databasesDspm':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingDatabasesDspmResponse,
            Map<String, dynamic>
          >(databasesDspm, (value) => value.toMap()),
      'description': description,
      'mdcContainersAgentlessDiscoveryK8S':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingMdcContainersAgentlessDiscoveryK8SResponse,
            Map<String, dynamic>
          >(mdcContainersAgentlessDiscoveryK8S, (value) => value.toMap()),
      'mdcContainersImageAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingMdcContainersImageAssessmentResponse,
            Map<String, dynamic>
          >(mdcContainersImageAssessment, (value) => value.toMap()),
      'offeringType': offeringType,
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingVmScannersResponse,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciem: pulumi.decodeOptionalObjectInput(
        map['ciem'],
        DefenderCspmAwsOfferingCiemResponse.fromMap,
      ),
      dataSensitivityDiscovery: pulumi.decodeOptionalObjectInput(
        map['dataSensitivityDiscovery'],
        DefenderCspmAwsOfferingDataSensitivityDiscoveryResponse.fromMap,
      ),
      databasesDspm: pulumi.decodeOptionalObjectInput(
        map['databasesDspm'],
        DefenderCspmAwsOfferingDatabasesDspmResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      mdcContainersAgentlessDiscoveryK8S: pulumi.decodeOptionalObjectInput(
        map['mdcContainersAgentlessDiscoveryK8S'],
        DefenderCspmAwsOfferingMdcContainersAgentlessDiscoveryK8SResponse
            .fromMap,
      ),
      mdcContainersImageAssessment: pulumi.decodeOptionalObjectInput(
        map['mdcContainersImageAssessment'],
        DefenderCspmAwsOfferingMdcContainersImageAssessmentResponse.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderCspmAwsOfferingVmScannersResponse.fromMap,
      ),
    );
  }
}
