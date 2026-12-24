import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_advanced_security_options.dart';
import 'domain_auto_tune_options.dart';
import 'domain_cluster_config.dart';
import 'domain_cognito_options.dart';
import 'domain_domain_endpoint_options.dart';
import 'domain_ebs_options.dart';
import 'domain_encrypt_at_rest.dart';
import 'domain_log_publishing_option.dart';
import 'domain_node_to_node_encryption.dart';
import 'domain_snapshot_options.dart';
import 'domain_vpc_options.dart';
import 'policy_document.dart';

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// IAM policy document specifying the access policies for the domain.
  final pulumi.Input<dynamic>? accessPolicies,

  /// Key-value string pairs to specify advanced configuration options. Note that the values for these configuration options must be strings (wrapped in quotes) or they may be wrong and cause a perpetual diff, causing the provider to want to recreate your Elasticsearch domain on every apply.
  final pulumi.Input<Map<String, String>?>? advancedOptions,

  /// Configuration block for [fine-grained access control](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/fgac.html). Detailed below.
  final pulumi.Input<DomainAdvancedSecurityOptions?>? advancedSecurityOptions,

  /// ARN of the domain.
  final pulumi.Input<String?>? arn,

  /// Configuration block for the Auto-Tune options of the domain. Detailed below.
  final pulumi.Input<DomainAutoTuneOptions?>? autoTuneOptions,

  /// Configuration block for the cluster of the domain. Detailed below.
  final pulumi.Input<DomainClusterConfig?>? clusterConfig,

  /// Configuration block for authenticating Kibana with Cognito. Detailed below.
  final pulumi.Input<DomainCognitoOptions?>? cognitoOptions,

  /// Configuration block for domain endpoint HTTP(S) related options. Detailed below.
  final pulumi.Input<DomainDomainEndpointOptions?>? domainEndpointOptions,

  /// Unique identifier for the domain.
  final pulumi.Input<String?>? domainId,

  /// Name of the domain.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? domainName,

  /// Configuration block for EBS related options, may be required based on chosen [instance size](https://aws.amazon.com/elasticsearch-service/pricing/). Detailed below.
  final pulumi.Input<DomainEbsOptions?>? ebsOptions,

  /// Version of Elasticsearch to deploy. Defaults to `1.5`.
  final pulumi.Input<String?>? elasticsearchVersion,

  /// Configuration block for encrypt at rest options. Only available for [certain instance types](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/aes-supported-instance-types.html). Detailed below.
  final pulumi.Input<DomainEncryptAtRest?>? encryptAtRest,

  /// Domain-specific endpoint used to submit index, search, and data upload requests.
  final pulumi.Input<String?>? endpoint,

  /// Domain-specific endpoint for kibana without HTTPS scheme.
  final pulumi.Input<String?>? kibanaEndpoint,

  /// Configuration block for publishing slow and application logs to CloudWatch Logs. This block can be declared multiple times, for each log_type, within the same resource. Detailed below.
  final pulumi.Input<List<DomainLogPublishingOption>?>? logPublishingOptions,

  /// Configuration block for node-to-node encryption options. Detailed below.
  final pulumi.Input<DomainNodeToNodeEncryption?>? nodeToNodeEncryption,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for snapshot related options. Detailed below. DEPRECATED. For domains running Elasticsearch 5.3 and later, Amazon ES takes hourly automated snapshots, making this setting irrelevant. For domains running earlier versions of Elasticsearch, Amazon ES takes daily automated snapshots.
  final pulumi.Input<DomainSnapshotOptions?>? snapshotOptions,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for VPC related options. Adding or removing this configuration forces a new resource ([documentation](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html#es-vpc-limitations)). Detailed below.
  final pulumi.Input<DomainVpcOptions?>? vpcOptions,
}) {
  /// Typed view of [accessPolicies].
  pulumi.Output<pulumi.Union<String, PolicyDocument>?>?
  get accessPoliciesValue =>
      accessPolicies?.toOutput().apply<pulumi.Union<String, PolicyDocument>?>(
        (value) => switch (value) {
          null => null,
          String item => pulumi.Union<String, PolicyDocument>.fromT0(item),
          PolicyDocument item => pulumi.Union<String, PolicyDocument>.fromT1(
            item,
          ),
          Map item => pulumi.Union<String, PolicyDocument>.fromT1(
            pulumi.decodeObject(item, PolicyDocument.fromMap),
          ),
          _ => throw FormatException('Invalid value for accessPolicies'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies': ?accessPolicies,
      'advancedOptions': ?advancedOptions,
      'advancedSecurityOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainAdvancedSecurityOptions,
            Map<String, dynamic>
          >(advancedSecurityOptions, (value) => value.toMap()),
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
      'domainEndpointOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDomainEndpointOptions,
            Map<String, dynamic>
          >(domainEndpointOptions, (value) => value.toMap()),
      'domainId': ?domainId,
      'domainName': ?domainName,
      'ebsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainEbsOptions,
            Map<String, dynamic>
          >(ebsOptions, (value) => value.toMap()),
      'elasticsearchVersion': ?elasticsearchVersion,
      'encryptAtRest':
          ?pulumi.Input.mapOptionalInputValue<
            DomainEncryptAtRest,
            Map<String, dynamic>
          >(encryptAtRest, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'kibanaEndpoint': ?kibanaEndpoint,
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
      'region': ?region,
      'snapshotOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainSnapshotOptions,
            Map<String, dynamic>
          >(snapshotOptions, (value) => value.toMap()),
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
        (value) => value,
      ),
      advancedOptions: pulumi.decodeOptionalInput(
        map['advancedOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      advancedSecurityOptions: pulumi.decodeOptionalObjectInput(
        map['advancedSecurityOptions'],
        DomainAdvancedSecurityOptions.fromMap,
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
      domainEndpointOptions: pulumi.decodeOptionalObjectInput(
        map['domainEndpointOptions'],
        DomainDomainEndpointOptions.fromMap,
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
      elasticsearchVersion: pulumi.decodeOptionalInput(
        map['elasticsearchVersion'],
        pulumi.decodeString,
      ),
      encryptAtRest: pulumi.decodeOptionalObjectInput(
        map['encryptAtRest'],
        DomainEncryptAtRest.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      kibanaEndpoint: pulumi.decodeOptionalInput(
        map['kibanaEndpoint'],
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotOptions: pulumi.decodeOptionalObjectInput(
        map['snapshotOptions'],
        DomainSnapshotOptions.fromMap,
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
