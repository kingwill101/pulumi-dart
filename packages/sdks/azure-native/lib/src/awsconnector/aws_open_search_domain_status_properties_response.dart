// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advanced_security_options_response.dart';
import 'auto_tune_options_output_response.dart';
import 'change_progress_details_response.dart';
import 'cluster_config_response.dart';
import 'cognito_options_response.dart';
import 'domain_endpoint_options_response.dart';
import 'domain_processing_status_type_enum_value_response.dart';
import 'ebsoptions_response.dart';
import 'encryption_at_rest_options_response.dart';
import 'ipaddress_type_enum_value_response.dart';
import 'log_publishing_option_response.dart';
import 'modifying_properties_response.dart';
import 'node_to_node_encryption_options_response.dart';
import 'off_peak_window_options_response.dart';
import 'service_software_options_response.dart';
import 'snapshot_options_response.dart';
import 'software_update_options_response.dart';
import 'vpcderived_info_response.dart';

/// Definition of awsOpenSearchDomainStatus
class const AwsOpenSearchDomainStatusPropertiesResponse({
  /// &lt;p&gt;Identity and Access Management (IAM) policy document specifying the access policies for the domain.&lt;/p&gt;
  final pulumi.Input<String?>? accessPolicies,

  /// &lt;p&gt;Key-value pairs that specify advanced configuration options.&lt;/p&gt;
  final pulumi.Input<Map<String, String>?>? advancedOptions,

  /// &lt;p&gt;Settings for fine-grained access control.&lt;/p&gt;
  final pulumi.Input<AdvancedSecurityOptionsResponse?>? advancedSecurityOptions,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the domain. For more information, see &lt;a href='https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html'&gt;IAM identifiers &lt;/a&gt; in the &lt;i&gt;AWS Identity and Access Management User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? arn,

  /// &lt;p&gt;Auto-Tune settings for the domain.&lt;/p&gt;
  final pulumi.Input<AutoTuneOptionsOutputResponse?>? autoTuneOptions,

  /// &lt;p&gt;Information about a configuration change happening on the domain.&lt;/p&gt;
  final pulumi.Input<ChangeProgressDetailsResponse?>? changeProgressDetails,

  /// &lt;p&gt;Container for the cluster configuration of the domain.&lt;/p&gt;
  final pulumi.Input<ClusterConfigResponse?>? clusterConfig,

  /// &lt;p&gt;Key-value pairs to configure Amazon Cognito authentication for OpenSearch Dashboards.&lt;/p&gt;
  final pulumi.Input<CognitoOptionsResponse?>? cognitoOptions,

  /// &lt;p&gt;Creation status of an OpenSearch Service domain. True if domain creation is complete. False if domain creation is still in progress.&lt;/p&gt;
  final pulumi.Input<bool?>? created,

  /// &lt;p&gt;Deletion status of an OpenSearch Service domain. True if domain deletion is complete. False if domain deletion is still in progress. Once deletion is complete, the status of the domain is no longer returned.&lt;/p&gt;
  final pulumi.Input<bool?>? deleted,

  /// &lt;p&gt;Additional options for the domain endpoint, such as whether to require HTTPS for all traffic.&lt;/p&gt;
  final pulumi.Input<DomainEndpointOptionsResponse?>? domainEndpointOptions,

  /// &lt;p&gt;Unique identifier for the domain.&lt;/p&gt;
  final pulumi.Input<String?>? domainId,

  /// &lt;p&gt;Name of the domain. Domain names are unique across all domains owned by the same account within an Amazon Web Services Region.&lt;/p&gt;
  final pulumi.Input<String?>? domainName,

  /// &lt;p&gt;The status of any changes that are currently in progress for the domain.&lt;/p&gt;
  final pulumi.Input<DomainProcessingStatusTypeEnumValueResponse?>?
  domainProcessingStatus,

  /// &lt;p&gt;Container for EBS-based storage settings for the domain.&lt;/p&gt;
  final pulumi.Input<EBSOptionsResponse?>? ebsOptions,

  /// &lt;p&gt;Encryption at rest settings for the domain.&lt;/p&gt;
  final pulumi.Input<EncryptionAtRestOptionsResponse?>? encryptionAtRestOptions,

  /// &lt;p&gt;Domain-specific endpoint used to submit index, search, and data upload requests to the domain.&lt;/p&gt;
  final pulumi.Input<String?>? endpoint,

  /// &lt;p&gt;If &lt;code&gt;IPAddressType&lt;/code&gt; to set to &lt;code&gt;dualstack&lt;/code&gt;, a version 2 domain endpoint is provisioned. This endpoint functions like a normal endpoint, except that it works with both IPv4 and IPv6 IP addresses. Normal endpoints work only with IPv4 IP addresses. &lt;/p&gt;
  final pulumi.Input<String?>? endpointV2,

  /// &lt;p&gt;The key-value pair that exists if the OpenSearch Service domain uses VPC endpoints. Example &lt;code&gt;key, value&lt;/code&gt;: &lt;code&gt;'vpc','vpc-endpoint-h2dsd34efgyghrtguk5gt6j2foh4.us-east-1.es.amazonaws.com'&lt;/code&gt;.&lt;/p&gt;
  final pulumi.Input<Map<String, String>?>? endpoints,

  /// &lt;p&gt;Version of OpenSearch or Elasticsearch that the domain is running, in the format &lt;code&gt;Elasticsearch_X.Y&lt;/code&gt; or &lt;code&gt;OpenSearch_X.Y&lt;/code&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? engineVersion,

  /// &lt;p&gt;The type of IP addresses supported by the endpoint for the domain.&lt;/p&gt;
  final pulumi.Input<IPAddressTypeEnumValueResponse?>? ipAddressType,

  /// &lt;p&gt;Log publishing options for the domain.&lt;/p&gt;
  final pulumi.Input<Map<String, LogPublishingOptionResponse>?>?
  logPublishingOptions,

  /// &lt;p&gt;Information about the domain properties that are currently being modified.&lt;/p&gt;
  final pulumi.Input<List<ModifyingPropertiesResponse>?>? modifyingProperties,

  /// &lt;p&gt;Whether node-to-node encryption is enabled or disabled.&lt;/p&gt;
  final pulumi.Input<NodeToNodeEncryptionOptionsResponse?>?
  nodeToNodeEncryptionOptions,

  /// &lt;p&gt;Options that specify a custom 10-hour window during which OpenSearch Service can perform configuration changes on the domain.&lt;/p&gt;
  final pulumi.Input<OffPeakWindowOptionsResponse?>? offPeakWindowOptions,

  /// &lt;p&gt;The status of the domain configuration. True if OpenSearch Service is processing configuration changes. False if the configuration is active.&lt;/p&gt;
  final pulumi.Input<bool?>? processing,

  /// &lt;p&gt;The current status of the domain's service software.&lt;/p&gt;
  final pulumi.Input<ServiceSoftwareOptionsResponse?>? serviceSoftwareOptions,

  /// &lt;p&gt;DEPRECATED. Container for parameters required to configure automated snapshots of domain indexes.&lt;/p&gt;
  final pulumi.Input<SnapshotOptionsResponse?>? snapshotOptions,

  /// &lt;p&gt;Service software update options for the domain.&lt;/p&gt;
  final pulumi.Input<SoftwareUpdateOptionsResponse?>? softwareUpdateOptions,

  /// &lt;p&gt;The status of a domain version upgrade to a new version of OpenSearch or Elasticsearch. True if OpenSearch Service is in the process of a version upgrade. False if the configuration is active.&lt;/p&gt;
  final pulumi.Input<bool?>? upgradeProcessing,

  /// &lt;p&gt;The VPC configuration for the domain.&lt;/p&gt;
  final pulumi.Input<VPCDerivedInfoResponse?>? vpcOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies': ?accessPolicies,
      'advancedOptions': ?advancedOptions,
      'advancedSecurityOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AdvancedSecurityOptionsResponse,
            Map<String, dynamic>
          >(advancedSecurityOptions, (value) => value.toMap()),
      'arn': ?arn,
      'autoTuneOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AutoTuneOptionsOutputResponse,
            Map<String, dynamic>
          >(autoTuneOptions, (value) => value.toMap()),
      'changeProgressDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ChangeProgressDetailsResponse,
            Map<String, dynamic>
          >(changeProgressDetails, (value) => value.toMap()),
      'clusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfigResponse,
            Map<String, dynamic>
          >(clusterConfig, (value) => value.toMap()),
      'cognitoOptions':
          ?pulumi.Input.mapOptionalInputValue<
            CognitoOptionsResponse,
            Map<String, dynamic>
          >(cognitoOptions, (value) => value.toMap()),
      'created': ?created,
      'deleted': ?deleted,
      'domainEndpointOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DomainEndpointOptionsResponse,
            Map<String, dynamic>
          >(domainEndpointOptions, (value) => value.toMap()),
      'domainId': ?domainId,
      'domainName': ?domainName,
      'domainProcessingStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DomainProcessingStatusTypeEnumValueResponse,
            Map<String, dynamic>
          >(domainProcessingStatus, (value) => value.toMap()),
      'ebsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EBSOptionsResponse,
            Map<String, dynamic>
          >(ebsOptions, (value) => value.toMap()),
      'encryptionAtRestOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionAtRestOptionsResponse,
            Map<String, dynamic>
          >(encryptionAtRestOptions, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'endpointV2': ?endpointV2,
      'endpoints': ?endpoints,
      'engineVersion': ?engineVersion,
      'ipAddressType':
          ?pulumi.Input.mapOptionalInputValue<
            IPAddressTypeEnumValueResponse,
            Map<String, dynamic>
          >(ipAddressType, (value) => value.toMap()),
      'logPublishingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, LogPublishingOptionResponse>,
            Map<String, Map<String, dynamic>>
          >(
            logPublishingOptions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  LogPublishingOptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modifyingProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<ModifyingPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            modifyingProperties,
            (value) =>
                pulumi.Input.encodeList<
                  ModifyingPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeToNodeEncryptionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            NodeToNodeEncryptionOptionsResponse,
            Map<String, dynamic>
          >(nodeToNodeEncryptionOptions, (value) => value.toMap()),
      'offPeakWindowOptions':
          ?pulumi.Input.mapOptionalInputValue<
            OffPeakWindowOptionsResponse,
            Map<String, dynamic>
          >(offPeakWindowOptions, (value) => value.toMap()),
      'processing': ?processing,
      'serviceSoftwareOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSoftwareOptionsResponse,
            Map<String, dynamic>
          >(serviceSoftwareOptions, (value) => value.toMap()),
      'snapshotOptions':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotOptionsResponse,
            Map<String, dynamic>
          >(snapshotOptions, (value) => value.toMap()),
      'softwareUpdateOptions':
          ?pulumi.Input.mapOptionalInputValue<
            SoftwareUpdateOptionsResponse,
            Map<String, dynamic>
          >(softwareUpdateOptions, (value) => value.toMap()),
      'upgradeProcessing': ?upgradeProcessing,
      'vpcOptions':
          ?pulumi.Input.mapOptionalInputValue<
            VPCDerivedInfoResponse,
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
        AdvancedSecurityOptionsResponse.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoTuneOptions: pulumi.decodeOptionalObjectInput(
        map['autoTuneOptions'],
        AutoTuneOptionsOutputResponse.fromMap,
      ),
      changeProgressDetails: pulumi.decodeOptionalObjectInput(
        map['changeProgressDetails'],
        ChangeProgressDetailsResponse.fromMap,
      ),
      clusterConfig: pulumi.decodeOptionalObjectInput(
        map['clusterConfig'],
        ClusterConfigResponse.fromMap,
      ),
      cognitoOptions: pulumi.decodeOptionalObjectInput(
        map['cognitoOptions'],
        CognitoOptionsResponse.fromMap,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeBool),
      deleted: pulumi.decodeOptionalInput(map['deleted'], pulumi.decodeBool),
      domainEndpointOptions: pulumi.decodeOptionalObjectInput(
        map['domainEndpointOptions'],
        DomainEndpointOptionsResponse.fromMap,
      ),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainProcessingStatus: pulumi.decodeOptionalObjectInput(
        map['domainProcessingStatus'],
        DomainProcessingStatusTypeEnumValueResponse.fromMap,
      ),
      ebsOptions: pulumi.decodeOptionalObjectInput(
        map['ebsOptions'],
        EBSOptionsResponse.fromMap,
      ),
      encryptionAtRestOptions: pulumi.decodeOptionalObjectInput(
        map['encryptionAtRestOptions'],
        EncryptionAtRestOptionsResponse.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      endpointV2: pulumi.decodeOptionalInput(
        map['endpointV2'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalObjectInput(
        map['ipAddressType'],
        IPAddressTypeEnumValueResponse.fromMap,
      ),
      logPublishingOptions: pulumi.decodeOptionalInput(
        map['logPublishingOptions'],
        (value) =>
            pulumi.decodeObjectMap(value, LogPublishingOptionResponse.fromMap),
      ),
      modifyingProperties: pulumi.decodeOptionalInput(
        map['modifyingProperties'],
        (value) =>
            pulumi.decodeObjectList(value, ModifyingPropertiesResponse.fromMap),
      ),
      nodeToNodeEncryptionOptions: pulumi.decodeOptionalObjectInput(
        map['nodeToNodeEncryptionOptions'],
        NodeToNodeEncryptionOptionsResponse.fromMap,
      ),
      offPeakWindowOptions: pulumi.decodeOptionalObjectInput(
        map['offPeakWindowOptions'],
        OffPeakWindowOptionsResponse.fromMap,
      ),
      processing: pulumi.decodeOptionalInput(
        map['processing'],
        pulumi.decodeBool,
      ),
      serviceSoftwareOptions: pulumi.decodeOptionalObjectInput(
        map['serviceSoftwareOptions'],
        ServiceSoftwareOptionsResponse.fromMap,
      ),
      snapshotOptions: pulumi.decodeOptionalObjectInput(
        map['snapshotOptions'],
        SnapshotOptionsResponse.fromMap,
      ),
      softwareUpdateOptions: pulumi.decodeOptionalObjectInput(
        map['softwareUpdateOptions'],
        SoftwareUpdateOptionsResponse.fromMap,
      ),
      upgradeProcessing: pulumi.decodeOptionalInput(
        map['upgradeProcessing'],
        pulumi.decodeBool,
      ),
      vpcOptions: pulumi.decodeOptionalObjectInput(
        map['vpcOptions'],
        VPCDerivedInfoResponse.fromMap,
      ),
    );
  }
}
