// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_for_containers_aws_offering_cloud_watch_to_kinesis.dart';
import 'defender_for_containers_aws_offering_kinesis_to_s3.dart';
import 'defender_for_containers_aws_offering_kubernetes_data_collection.dart';
import 'defender_for_containers_aws_offering_kubernetes_service.dart';
import 'defender_for_containers_aws_offering_mdc_containers_agentless_discovery_k8_s.dart';
import 'defender_for_containers_aws_offering_mdc_containers_image_assessment.dart';
import 'defender_for_containers_aws_offering_vm_scanners.dart';

/// The Defender for Containers AWS offering
class const DefenderForContainersAwsOffering({
  /// The cloudwatch to kinesis connection configuration
  final pulumi.Input<DefenderForContainersAwsOfferingCloudWatchToKinesis?>?
  cloudWatchToKinesis,

  /// The externalId used by the data reader to prevent the confused deputy attack
  final pulumi.Input<String?>? dataCollectionExternalId,

  /// Is audit logs data collection enabled
  final pulumi.Input<bool?>? enableAuditLogsAutoProvisioning,

  /// Is Microsoft Defender for Cloud Kubernetes agent auto provisioning enabled
  final pulumi.Input<bool?>? enableDefenderAgentAutoProvisioning,

  /// Is Policy Kubernetes agent auto provisioning enabled
  final pulumi.Input<bool?>? enablePolicyAgentAutoProvisioning,

  /// The kinesis to s3 connection configuration
  final pulumi.Input<DefenderForContainersAwsOfferingKinesisToS3?>? kinesisToS3,

  /// The retention time in days of kube audit logs set on the CloudWatch log group
  final pulumi.Input<double?>? kubeAuditRetentionTime,

  /// The kubernetes data collection connection configuration
  final pulumi.Input<DefenderForContainersAwsOfferingKubernetesDataCollection?>?
  kubernetesDataCollection,

  /// The kubernetes service connection configuration
  final pulumi.Input<DefenderForContainersAwsOfferingKubernetesService?>?
  kubernetesService,

  /// The Microsoft Defender container agentless discovery K8s configuration
  final pulumi.Input<
    DefenderForContainersAwsOfferingMdcContainersAgentlessDiscoveryK8S?
  >?
  mdcContainersAgentlessDiscoveryK8S,

  /// The Microsoft Defender container image assessment configuration
  final pulumi.Input<
    DefenderForContainersAwsOfferingMdcContainersImageAssessment?
  >?
  mdcContainersImageAssessment,

  /// The type of the security offering.
  /// Expected value is 'DefenderForContainersAws'.
  required final pulumi.Input<String> offeringType,

  /// The Microsoft Defender for Container K8s VM host scanning configuration
  final pulumi.Input<DefenderForContainersAwsOfferingVmScanners?>? vmScanners,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchToKinesis':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersAwsOfferingCloudWatchToKinesis,
            Map<String, dynamic>
          >(cloudWatchToKinesis, (value) => value.toMap()),
      'dataCollectionExternalId': ?dataCollectionExternalId,
      'enableAuditLogsAutoProvisioning': ?enableAuditLogsAutoProvisioning,
      'enableDefenderAgentAutoProvisioning':
          ?enableDefenderAgentAutoProvisioning,
      'enablePolicyAgentAutoProvisioning': ?enablePolicyAgentAutoProvisioning,
      'kinesisToS3':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersAwsOfferingKinesisToS3,
            Map<String, dynamic>
          >(kinesisToS3, (value) => value.toMap()),
      'kubeAuditRetentionTime': ?kubeAuditRetentionTime,
      'kubernetesDataCollection':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersAwsOfferingKubernetesDataCollection,
            Map<String, dynamic>
          >(kubernetesDataCollection, (value) => value.toMap()),
      'kubernetesService':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersAwsOfferingKubernetesService,
            Map<String, dynamic>
          >(kubernetesService, (value) => value.toMap()),
      'mdcContainersAgentlessDiscoveryK8S':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersAwsOfferingMdcContainersAgentlessDiscoveryK8S,
            Map<String, dynamic>
          >(mdcContainersAgentlessDiscoveryK8S, (value) => value.toMap()),
      'mdcContainersImageAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersAwsOfferingMdcContainersImageAssessment,
            Map<String, dynamic>
          >(mdcContainersImageAssessment, (value) => value.toMap()),
      'offeringType': offeringType,
      'vmScanners':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderForContainersAwsOfferingVmScanners,
            Map<String, dynamic>
          >(vmScanners, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchToKinesis: pulumi.decodeOptionalObjectInput(
        map['cloudWatchToKinesis'],
        DefenderForContainersAwsOfferingCloudWatchToKinesis.fromMap,
      ),
      dataCollectionExternalId: pulumi.decodeOptionalInput(
        map['dataCollectionExternalId'],
        pulumi.decodeString,
      ),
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
      kinesisToS3: pulumi.decodeOptionalObjectInput(
        map['kinesisToS3'],
        DefenderForContainersAwsOfferingKinesisToS3.fromMap,
      ),
      kubeAuditRetentionTime: pulumi.decodeOptionalInput(
        map['kubeAuditRetentionTime'],
        pulumi.decodeNumber,
      ),
      kubernetesDataCollection: pulumi.decodeOptionalObjectInput(
        map['kubernetesDataCollection'],
        DefenderForContainersAwsOfferingKubernetesDataCollection.fromMap,
      ),
      kubernetesService: pulumi.decodeOptionalObjectInput(
        map['kubernetesService'],
        DefenderForContainersAwsOfferingKubernetesService.fromMap,
      ),
      mdcContainersAgentlessDiscoveryK8S: pulumi.decodeOptionalObjectInput(
        map['mdcContainersAgentlessDiscoveryK8S'],
        DefenderForContainersAwsOfferingMdcContainersAgentlessDiscoveryK8S
            .fromMap,
      ),
      mdcContainersImageAssessment: pulumi.decodeOptionalObjectInput(
        map['mdcContainersImageAssessment'],
        DefenderForContainersAwsOfferingMdcContainersImageAssessment.fromMap,
      ),
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      vmScanners: pulumi.decodeOptionalObjectInput(
        map['vmScanners'],
        DefenderForContainersAwsOfferingVmScanners.fromMap,
      ),
    );
  }
}
