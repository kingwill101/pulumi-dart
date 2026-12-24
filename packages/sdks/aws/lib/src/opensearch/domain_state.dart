// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_advanced_security_options.dart';
import 'domain_aiml_options.dart';
import 'domain_auto_tune_options.dart';
import 'domain_cluster_config.dart';
import 'domain_cognito_options.dart';
import 'domain_deployment_strategy_options.dart';
import 'domain_domain_endpoint_options.dart';
import 'domain_ebs_options.dart';
import 'domain_encrypt_at_rest.dart';
import 'domain_identity_center_options.dart';
import 'domain_log_publishing_option.dart';
import 'domain_node_to_node_encryption.dart';
import 'domain_off_peak_window_options.dart';
import 'domain_snapshot_options.dart';
import 'domain_software_update_options.dart';
import 'domain_vpc_options.dart';

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// IAM policy document specifying the access policies for the domain.
  final pulumi.Input<String?>? accessPolicies,

  /// Key-value string pairs to specify advanced configuration options. Note that the values for these configuration options must be strings (wrapped in quotes) or they may be wrong and cause a perpetual diff, causing the provider to want to recreate your OpenSearch domain on every apply.
  final pulumi.Input<Map<String, String>?>? advancedOptions,

  /// Configuration block for [fine-grained access control](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html). Detailed below.
  final pulumi.Input<DomainAdvancedSecurityOptions?>? advancedSecurityOptions,

  /// Configuration block for parameters required to enable all machine learning features. Detailed below.
  final pulumi.Input<DomainAimlOptions?>? aimlOptions,

  /// ARN of the domain.
  final pulumi.Input<String?>? arn,

  /// Configuration block for the Auto-Tune options of the domain. Detailed below.
  final pulumi.Input<DomainAutoTuneOptions?>? autoTuneOptions,

  /// Configuration block for the cluster of the domain. Detailed below.
  final pulumi.Input<DomainClusterConfig?>? clusterConfig,

  /// Configuration block for authenticating dashboard with Cognito. Detailed below.
  final pulumi.Input<DomainCognitoOptions?>? cognitoOptions,

  /// Domain-specific endpoint for Dashboard without HTTPS scheme.
  final pulumi.Input<String?>? dashboardEndpoint,

  /// V2 domain endpoint for Dashboard that works with both IPv4 and IPv6 addresses, without HTTPS scheme.
  final pulumi.Input<String?>? dashboardEndpointV2,

  /// Configuration block for the deployment strategy options of the domain. Detailed below.
  final pulumi.Input<DomainDeploymentStrategyOptions?>?
  deploymentStrategyOptions,

  /// Configuration block for domain endpoint HTTP(S) related options. Detailed below.
  final pulumi.Input<DomainDomainEndpointOptions?>? domainEndpointOptions,

  /// Dual stack hosted zone ID for the domain.
  final pulumi.Input<String?>? domainEndpointV2HostedZoneId,

  /// Unique identifier for the domain.
  final pulumi.Input<String?>? domainId,

  /// Name of the domain.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? domainName,

  /// Configuration block for EBS related options, may be required based on chosen [instance size](https://aws.amazon.com/opensearch-service/pricing/). Detailed below.
  final pulumi.Input<DomainEbsOptions?>? ebsOptions,

  /// Configuration block for encrypt at rest options. Only available for [certain instance types](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/encryption-at-rest.html). Detailed below.
  final pulumi.Input<DomainEncryptAtRest?>? encryptAtRest,

  /// Domain-specific endpoint used to submit index, search, and data upload requests.
  final pulumi.Input<String?>? endpoint,

  /// V2 domain endpoint that works with both IPv4 and IPv6 addresses, used to submit index, search, and data upload requests.
  final pulumi.Input<String?>? endpointV2,

  /// Either `Elasticsearch_X.Y` or `OpenSearch_X.Y` to specify the engine version for the Amazon OpenSearch Service domain. For example, `OpenSearch_1.0` or `Elasticsearch_7.9`. See [Creating and managing Amazon OpenSearch Service domains](http://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomains). Defaults to the latest version of OpenSearch.
  final pulumi.Input<String?>? engineVersion,

  /// Configuration block for enabling and managing IAM Identity Center integration within a domain. Detailed below.
  final pulumi.Input<DomainIdentityCenterOptions?>? identityCenterOptions,

  /// IP address type for the endpoint. Valid values are `ipv4` and `dualstack`.
  final pulumi.Input<String?>? ipAddressType,

  /// Configuration block for publishing slow and application logs to CloudWatch Logs. This block can be declared multiple times, for each log_type, within the same resource. Detailed below.
  final pulumi.Input<List<DomainLogPublishingOption>?>? logPublishingOptions,

  /// Configuration block for node-to-node encryption options. Detailed below.
  final pulumi.Input<DomainNodeToNodeEncryption?>? nodeToNodeEncryption,

  /// Configuration to add Off Peak update options. ([documentation](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html)). Detailed below.
  final pulumi.Input<DomainOffPeakWindowOptions?>? offPeakWindowOptions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for snapshot related options. Detailed below. DEPRECATED. For domains running OpenSearch 5.3 and later, Amazon OpenSearch takes hourly automated snapshots, making this setting irrelevant. For domains running earlier versions, OpenSearch takes daily automated snapshots.
  final pulumi.Input<DomainSnapshotOptions?>? snapshotOptions,

  /// Software update options for the domain. Detailed below.
  final pulumi.Input<DomainSoftwareUpdateOptions?>? softwareUpdateOptions,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for VPC related options. Adding or removing this configuration forces a new resource ([documentation](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html)). Detailed below.
  final pulumi.Input<DomainVpcOptions?>? vpcOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies': ?accessPolicies,
      'advancedOptions': ?advancedOptions,
      'advancedSecurityOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAdvancedSecurityOptions,
            Map<String, dynamic>
          >(advancedSecurityOptions, (value) => value.toMap()),
      'aimlOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAimlOptions,
            Map<String, dynamic>
          >(aimlOptions, (value) => value.toMap()),
      'arn': ?arn,
      'autoTuneOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAutoTuneOptions,
            Map<String, dynamic>
          >(autoTuneOptions, (value) => value.toMap()),
      'clusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainClusterConfig,
            Map<String, dynamic>
          >(clusterConfig, (value) => value.toMap()),
      'cognitoOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCognitoOptions,
            Map<String, dynamic>
          >(cognitoOptions, (value) => value.toMap()),
      'dashboardEndpoint': ?dashboardEndpoint,
      'dashboardEndpointV2': ?dashboardEndpointV2,
      'deploymentStrategyOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDeploymentStrategyOptions,
            Map<String, dynamic>
          >(deploymentStrategyOptions, (value) => value.toMap()),
      'domainEndpointOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDomainEndpointOptions,
            Map<String, dynamic>
          >(domainEndpointOptions, (value) => value.toMap()),
      'domainEndpointV2HostedZoneId': ?domainEndpointV2HostedZoneId,
      'domainId': ?domainId,
      'domainName': ?domainName,
      'ebsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainEbsOptions,
            Map<String, dynamic>
          >(ebsOptions, (value) => value.toMap()),
      'encryptAtRest':
          ?pulumi.Input.mapOptionalInputValue<
            DomainEncryptAtRest,
            Map<String, dynamic>
          >(encryptAtRest, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'endpointV2': ?endpointV2,
      'engineVersion': ?engineVersion,
      'identityCenterOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainIdentityCenterOptions,
            Map<String, dynamic>
          >(identityCenterOptions, (value) => value.toMap()),
      'ipAddressType': ?ipAddressType,
      'logPublishingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainLogPublishingOption>,
            List<Map<String, dynamic>>
          >(
            logPublishingOptions,
            (value) =>
                pulumi.Input.encodeList<
                  DomainLogPublishingOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeToNodeEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            DomainNodeToNodeEncryption,
            Map<String, dynamic>
          >(nodeToNodeEncryption, (value) => value.toMap()),
      'offPeakWindowOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOffPeakWindowOptions,
            Map<String, dynamic>
          >(offPeakWindowOptions, (value) => value.toMap()),
      'region': ?region,
      'snapshotOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainSnapshotOptions,
            Map<String, dynamic>
          >(snapshotOptions, (value) => value.toMap()),
      'softwareUpdateOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainSoftwareUpdateOptions,
            Map<String, dynamic>
          >(softwareUpdateOptions, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainVpcOptions,
            Map<String, dynamic>
          >(vpcOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeOptionalInput(
        map['accessPolicies'],
        pulumi.decodeString,
      ),
      advancedOptions: pulumi.decodeOptionalInput(
        map['advancedOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      advancedSecurityOptions: pulumi.decodeOptionalObjectInput(
        map['advancedSecurityOptions'],
        DomainAdvancedSecurityOptions.fromMap,
      ),
      aimlOptions: pulumi.decodeOptionalObjectInput(
        map['aimlOptions'],
        DomainAimlOptions.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoTuneOptions: pulumi.decodeOptionalObjectInput(
        map['autoTuneOptions'],
        DomainAutoTuneOptions.fromMap,
      ),
      clusterConfig: pulumi.decodeOptionalObjectInput(
        map['clusterConfig'],
        DomainClusterConfig.fromMap,
      ),
      cognitoOptions: pulumi.decodeOptionalObjectInput(
        map['cognitoOptions'],
        DomainCognitoOptions.fromMap,
      ),
      dashboardEndpoint: pulumi.decodeOptionalInput(
        map['dashboardEndpoint'],
        pulumi.decodeString,
      ),
      dashboardEndpointV2: pulumi.decodeOptionalInput(
        map['dashboardEndpointV2'],
        pulumi.decodeString,
      ),
      deploymentStrategyOptions: pulumi.decodeOptionalObjectInput(
        map['deploymentStrategyOptions'],
        DomainDeploymentStrategyOptions.fromMap,
      ),
      domainEndpointOptions: pulumi.decodeOptionalObjectInput(
        map['domainEndpointOptions'],
        DomainDomainEndpointOptions.fromMap,
      ),
      domainEndpointV2HostedZoneId: pulumi.decodeOptionalInput(
        map['domainEndpointV2HostedZoneId'],
        pulumi.decodeString,
      ),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      ebsOptions: pulumi.decodeOptionalObjectInput(
        map['ebsOptions'],
        DomainEbsOptions.fromMap,
      ),
      encryptAtRest: pulumi.decodeOptionalObjectInput(
        map['encryptAtRest'],
        DomainEncryptAtRest.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      endpointV2: pulumi.decodeOptionalInput(
        map['endpointV2'],
        pulumi.decodeString,
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      identityCenterOptions: pulumi.decodeOptionalObjectInput(
        map['identityCenterOptions'],
        DomainIdentityCenterOptions.fromMap,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      logPublishingOptions: pulumi.decodeOptionalInput(
        map['logPublishingOptions'],
        (value) =>
            pulumi.decodeObjectList(value, DomainLogPublishingOption.fromMap),
      ),
      nodeToNodeEncryption: pulumi.decodeOptionalObjectInput(
        map['nodeToNodeEncryption'],
        DomainNodeToNodeEncryption.fromMap,
      ),
      offPeakWindowOptions: pulumi.decodeOptionalObjectInput(
        map['offPeakWindowOptions'],
        DomainOffPeakWindowOptions.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotOptions: pulumi.decodeOptionalObjectInput(
        map['snapshotOptions'],
        DomainSnapshotOptions.fromMap,
      ),
      softwareUpdateOptions: pulumi.decodeOptionalObjectInput(
        map['softwareUpdateOptions'],
        DomainSoftwareUpdateOptions.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcOptions: pulumi.decodeOptionalObjectInput(
        map['vpcOptions'],
        DomainVpcOptions.fromMap,
      ),
    );
  }
}
