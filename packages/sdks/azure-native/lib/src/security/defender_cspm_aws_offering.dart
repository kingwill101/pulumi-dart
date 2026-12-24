// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_cspm_aws_offering_ciem.dart';
import 'defender_cspm_aws_offering_data_sensitivity_discovery.dart';
import 'defender_cspm_aws_offering_databases_dspm.dart';
import 'defender_cspm_aws_offering_mdc_containers_agentless_discovery_k8_s.dart';
import 'defender_cspm_aws_offering_mdc_containers_image_assessment.dart';
import 'defender_cspm_aws_offering_vm_scanners.dart';

/// The CSPM P1 for AWS offering
class const DefenderCspmAwsOffering({
  /// Defenders CSPM Permissions Management offering configurations
  final pulumi.Input<DefenderCspmAwsOfferingCiem?>? ciem,

  /// The Microsoft Defender Data Sensitivity discovery configuration
  final pulumi.Input<DefenderCspmAwsOfferingDataSensitivityDiscovery?>?
  dataSensitivityDiscovery,

  /// The databases DSPM configuration
  final pulumi.Input<DefenderCspmAwsOfferingDatabasesDspm?>? databasesDspm,

  /// The Microsoft Defender container agentless discovery K8s configuration
  final pulumi.Input<
    DefenderCspmAwsOfferingMdcContainersAgentlessDiscoveryK8S?
  >?
  mdcContainersAgentlessDiscoveryK8S,

  /// The Microsoft Defender container image assessment configuration
  final pulumi.Input<DefenderCspmAwsOfferingMdcContainersImageAssessment?>?
  mdcContainersImageAssessment,

  /// The type of the security offering.
  /// Expected value is 'DefenderCspmAws'.
  required final pulumi.Input<String> offeringType,

  /// The Microsoft Defender for CSPM offering VM scanning configuration
  final pulumi.Input<DefenderCspmAwsOfferingVmScanners?>? vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciem':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingCiem,
            Map<String, dynamic>
          >(ciem, (value) => value.toMap()),
      'dataSensitivityDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingDataSensitivityDiscovery,
            Map<String, dynamic>
          >(dataSensitivityDiscovery, (value) => value.toMap()),
      'databasesDspm':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingDatabasesDspm,
            Map<String, dynamic>
          >(databasesDspm, (value) => value.toMap()),
      'mdcContainersAgentlessDiscoveryK8S':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingMdcContainersAgentlessDiscoveryK8S,
            Map<String, dynamic>
          >(mdcContainersAgentlessDiscoveryK8S, (value) => value.toMap()),
      'mdcContainersImageAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingMdcContainersImageAssessment,
            Map<String, dynamic>
          >(mdcContainersImageAssessment, (value) => value.toMap()),
      'offeringType': offeringType,
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingVmScanners,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciem: pulumi.decodeOptionalObjectInput(
        map['ciem'],
        DefenderCspmAwsOfferingCiem.fromMap,
      ),
      dataSensitivityDiscovery: pulumi.decodeOptionalObjectInput(
        map['dataSensitivityDiscovery'],
        DefenderCspmAwsOfferingDataSensitivityDiscovery.fromMap,
      ),
      databasesDspm: pulumi.decodeOptionalObjectInput(
        map['databasesDspm'],
        DefenderCspmAwsOfferingDatabasesDspm.fromMap,
      ),
      mdcContainersAgentlessDiscoveryK8S: pulumi.decodeOptionalObjectInput(
        map['mdcContainersAgentlessDiscoveryK8S'],
        DefenderCspmAwsOfferingMdcContainersAgentlessDiscoveryK8S.fromMap,
      ),
      mdcContainersImageAssessment: pulumi.decodeOptionalObjectInput(
        map['mdcContainersImageAssessment'],
        DefenderCspmAwsOfferingMdcContainersImageAssessment.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderCspmAwsOfferingVmScanners.fromMap,
      ),
    );
  }
}
