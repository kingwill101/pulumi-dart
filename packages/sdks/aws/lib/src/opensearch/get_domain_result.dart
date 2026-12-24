// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_advanced_security_option.dart';
import 'get_domain_auto_tune_option.dart';
import 'get_domain_cluster_config.dart';
import 'get_domain_cognito_option.dart';
import 'get_domain_deployment_strategy_option.dart';
import 'get_domain_ebs_option.dart';
import 'get_domain_encryption_at_rest.dart';
import 'get_domain_identity_center_option.dart';
import 'get_domain_log_publishing_option.dart';
import 'get_domain_node_to_node_encryption.dart';
import 'get_domain_off_peak_window_options.dart';
import 'get_domain_snapshot_option.dart';
import 'get_domain_software_update_option.dart';
import 'get_domain_vpc_option.dart';

/// Result data returned by getDomain.
class const GetDomainResult({
  /// Policy document attached to the domain.
  final String? accessPolicies,

  /// Key-value string pairs to specify advanced configuration options.
  final Map<String, String>? advancedOptions,

  /// Status of the OpenSearch domain's advanced security options. The block consists of the following attributes:
  final List<GetDomainAdvancedSecurityOption>? advancedSecurityOptions,

  /// ARN of the domain.
  final String? arn,

  /// Configuration of the Auto-Tune options of the domain.
  final List<GetDomainAutoTuneOption>? autoTuneOptions,

  /// Cluster configuration of the domain.
  final List<GetDomainClusterConfig>? clusterConfigs,

  /// Domain Amazon Cognito Authentication options for Dashboard.
  final List<GetDomainCognitoOption>? cognitoOptions,

  /// Status of the creation of the domain.
  final bool? created,

  /// Domain-specific endpoint used to access the [Dashboard application](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/dashboards.html).
  final String? dashboardEndpoint,

  /// V2 domain-specific endpoint used to access the [Dashboard application](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/dashboards.html)
  final String? dashboardEndpointV2,

  /// Status of the deletion of the domain.
  final bool? deleted,

  /// Deployment strategy options for the domain.
  final List<GetDomainDeploymentStrategyOption>? deploymentStrategyOptions,

  /// Dual stack hosted zone ID for the domain.
  final String? domainEndpointV2HostedZoneId,

  /// Unique identifier for the domain.
  final String? domainId,
  final String? domainName,

  /// EBS Options for the instances in the domain.
  final List<GetDomainEbsOption>? ebsOptions,

  /// Domain encryption at rest related options.
  final List<GetDomainEncryptionAtRest>? encryptionAtRests,

  /// Domain-specific endpoint used to submit index, search, and data upload requests.
  final String? endpoint,

  /// V2 domain-specific endpoint that works with both IPv4 and IPv6 addresses, used to submit index, search, and data upload requests.
  final String? endpointV2,

  /// OpenSearch version for the domain.
  final String? engineVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Configuration for enabling and managing IAM Identity Center integration within a domain.
  final List<GetDomainIdentityCenterOption>? identityCenterOptions,

  /// Type of IP addresses supported by the endpoint for the domain.
  final String? ipAddressType,

  /// Domain log publishing related options.
  final List<GetDomainLogPublishingOption>? logPublishingOptions,

  /// Domain in transit encryption related options.
  final List<GetDomainNodeToNodeEncryption>? nodeToNodeEncryptions,

  /// Off Peak update options
  final GetDomainOffPeakWindowOptions? offPeakWindowOptions,

  /// Status of a configuration change in the domain.
  final bool? processing,
  final String? region,

  /// Domain snapshot related options.
  final List<GetDomainSnapshotOption>? snapshotOptions,

  /// Software update options for the domain
  final List<GetDomainSoftwareUpdateOption>? softwareUpdateOptions,

  /// Tags assigned to the domain.
  final Map<String, String>? tags,

  /// VPC Options for private OpenSearch domains.
  final List<GetDomainVpcOption>? vpcOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies': ?accessPolicies,
      'advancedOptions': ?advancedOptions,
      'advancedSecurityOptions': ?switch (advancedSecurityOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainAdvancedSecurityOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'arn': ?arn,
      'autoTuneOptions': ?switch (autoTuneOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainAutoTuneOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterConfigs': ?switch (clusterConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainClusterConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'cognitoOptions': ?switch (cognitoOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainCognitoOption, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'created': ?created,
      'dashboardEndpoint': ?dashboardEndpoint,
      'dashboardEndpointV2': ?dashboardEndpointV2,
      'deleted': ?deleted,
      'deploymentStrategyOptions': ?switch (deploymentStrategyOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainDeploymentStrategyOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'domainEndpointV2HostedZoneId': ?domainEndpointV2HostedZoneId,
      'domainId': ?domainId,
      'domainName': ?domainName,
      'ebsOptions': ?switch (ebsOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainEbsOption, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'encryptionAtRests': ?switch (encryptionAtRests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainEncryptionAtRest,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'endpoint': ?endpoint,
      'endpointV2': ?endpointV2,
      'engineVersion': ?engineVersion,
      'id': ?id,
      'identityCenterOptions': ?switch (identityCenterOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainIdentityCenterOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipAddressType': ?ipAddressType,
      'logPublishingOptions': ?switch (logPublishingOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainLogPublishingOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nodeToNodeEncryptions': ?switch (nodeToNodeEncryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainNodeToNodeEncryption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'offPeakWindowOptions': ?offPeakWindowOptions?.toMap(),
      'processing': ?processing,
      'region': ?region,
      'snapshotOptions': ?switch (snapshotOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainSnapshotOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'softwareUpdateOptions': ?switch (softwareUpdateOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainSoftwareUpdateOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'vpcOptions': ?switch (vpcOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainVpcOption, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeOptional(
        map['accessPolicies'],
        pulumi.decodeString,
      ),
      advancedOptions: pulumi.decodeOptional(
        map['advancedOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      advancedSecurityOptions: pulumi.decodeOptional(
        map['advancedSecurityOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainAdvancedSecurityOption.fromMap,
        ),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      autoTuneOptions: pulumi.decodeOptional(
        map['autoTuneOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetDomainAutoTuneOption.fromMap),
      ),
      clusterConfigs: pulumi.decodeOptional(
        map['clusterConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetDomainClusterConfig.fromMap),
      ),
      cognitoOptions: pulumi.decodeOptional(
        map['cognitoOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetDomainCognitoOption.fromMap),
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeBool),
      dashboardEndpoint: pulumi.decodeOptional(
        map['dashboardEndpoint'],
        pulumi.decodeString,
      ),
      dashboardEndpointV2: pulumi.decodeOptional(
        map['dashboardEndpointV2'],
        pulumi.decodeString,
      ),
      deleted: pulumi.decodeOptional(map['deleted'], pulumi.decodeBool),
      deploymentStrategyOptions: pulumi.decodeOptional(
        map['deploymentStrategyOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainDeploymentStrategyOption.fromMap,
        ),
      ),
      domainEndpointV2HostedZoneId: pulumi.decodeOptional(
        map['domainEndpointV2HostedZoneId'],
        pulumi.decodeString,
      ),
      domainId: pulumi.decodeOptional(map['domainId'], pulumi.decodeString),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      ebsOptions: pulumi.decodeOptional(
        map['ebsOptions'],
        (value) => pulumi.decodeObjectList(value, GetDomainEbsOption.fromMap),
      ),
      encryptionAtRests: pulumi.decodeOptional(
        map['encryptionAtRests'],
        (value) =>
            pulumi.decodeObjectList(value, GetDomainEncryptionAtRest.fromMap),
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      endpointV2: pulumi.decodeOptional(map['endpointV2'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityCenterOptions: pulumi.decodeOptional(
        map['identityCenterOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainIdentityCenterOption.fromMap,
        ),
      ),
      ipAddressType: pulumi.decodeOptional(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      logPublishingOptions: pulumi.decodeOptional(
        map['logPublishingOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainLogPublishingOption.fromMap,
        ),
      ),
      nodeToNodeEncryptions: pulumi.decodeOptional(
        map['nodeToNodeEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainNodeToNodeEncryption.fromMap,
        ),
      ),
      offPeakWindowOptions: pulumi.decodeNullableObject(
        map['offPeakWindowOptions'],
        GetDomainOffPeakWindowOptions.fromMap,
      ),
      processing: pulumi.decodeOptional(map['processing'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      snapshotOptions: pulumi.decodeOptional(
        map['snapshotOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetDomainSnapshotOption.fromMap),
      ),
      softwareUpdateOptions: pulumi.decodeOptional(
        map['softwareUpdateOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainSoftwareUpdateOption.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcOptions: pulumi.decodeOptional(
        map['vpcOptions'],
        (value) => pulumi.decodeObjectList(value, GetDomainVpcOption.fromMap),
      ),
    );
  }
}
