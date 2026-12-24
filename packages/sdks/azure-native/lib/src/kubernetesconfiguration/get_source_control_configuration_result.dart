// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compliance_status_response.dart';
import 'helm_operator_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSourceControlConfiguration.
class GetSourceControlConfigurationResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Compliance Status of the Configuration
  final ComplianceStatusResponse? complianceStatus;

  /// Name-value pairs of protected configuration settings for the configuration
  final Map<String, String>? configurationProtectedSettings;

  /// Option to enable Helm Operator for this git configuration.
  final bool? enableHelmOperator;

  /// Properties for Helm operator.
  final HelmOperatorPropertiesResponse? helmOperatorProperties;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The name of the resource
  final String? name;

  /// Instance name of the operator - identifying the specific configuration.
  final String? operatorInstanceName;

  /// The namespace to which this operator is installed to. Maximum of 253 lower case alphanumeric characters, hyphen and period only.
  final String? operatorNamespace;

  /// Any Parameters for the Operator instance in string format.
  final String? operatorParams;

  /// Scope at which the operator will be installed.
  final String? operatorScope;

  /// Type of the operator
  final String? operatorType;

  /// The provisioning state of the resource provider.
  final String? provisioningState;

  /// Public Key associated with this SourceControl configuration (either generated within the cluster or provided by the user).
  final String? repositoryPublicKey;

  /// Url of the SourceControl Repository.
  final String? repositoryUrl;

  /// Base64-encoded known_hosts contents containing public SSH keys required to access private Git instances
  final String? sshKnownHostsContents;

  /// Top level metadata https://github.com/Azure/azure-resource-manager-rpc/blob/master/v1.0/common-api-contracts.md#system-metadata-for-all-azure-resources
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetSourceControlConfigurationResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [complianceStatus] Compliance Status of the Configuration
  /// [configurationProtectedSettings] Name-value pairs of protected configuration settings for the configuration
  /// [enableHelmOperator] Option to enable Helm Operator for this git configuration.
  /// [helmOperatorProperties] Properties for Helm operator.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [name] The name of the resource
  /// [operatorInstanceName] Instance name of the operator - identifying the specific configuration.
  /// [operatorNamespace] The namespace to which this operator is installed to. Maximum of 253 lower case alphanumeric characters, hyphen and period only.
  /// [operatorParams] Any Parameters for the Operator instance in string format.
  /// [operatorScope] Scope at which the operator will be installed.
  /// [operatorType] Type of the operator
  /// [provisioningState] The provisioning state of the resource provider.
  /// [repositoryPublicKey] Public Key associated with this SourceControl configuration (either generated within the cluster or provided by the user).
  /// [repositoryUrl] Url of the SourceControl Repository.
  /// [sshKnownHostsContents] Base64-encoded known_hosts contents containing public SSH keys required to access private Git instances
  /// [systemData] Top level metadata https://github.com/Azure/azure-resource-manager-rpc/blob/master/v1.0/common-api-contracts.md#system-metadata-for-all-azure-resources
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.complianceStatus,
    this.configurationProtectedSettings,
    this.enableHelmOperator,
    this.helmOperatorProperties,
    this.id,
    this.name,
    this.operatorInstanceName,
    String? operatorNamespace,
    this.operatorParams,
    this.operatorScope,
    this.operatorType,
    this.provisioningState,
    this.repositoryPublicKey,
    this.repositoryUrl,
    this.sshKnownHostsContents,
    this.systemData,
    this.type,
  }) : operatorNamespace = operatorNamespace ?? 'default';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'complianceStatus': ?complianceStatus?.toMap(),
      'configurationProtectedSettings': ?configurationProtectedSettings,
      'enableHelmOperator': ?enableHelmOperator,
      'helmOperatorProperties': ?helmOperatorProperties?.toMap(),
      'id': ?id,
      'name': ?name,
      'operatorInstanceName': ?operatorInstanceName,
      'operatorNamespace': ?operatorNamespace,
      'operatorParams': ?operatorParams,
      'operatorScope': ?operatorScope,
      'operatorType': ?operatorType,
      'provisioningState': ?provisioningState,
      'repositoryPublicKey': ?repositoryPublicKey,
      'repositoryUrl': ?repositoryUrl,
      'sshKnownHostsContents': ?sshKnownHostsContents,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      complianceStatus: pulumi.decodeNullableObject(
        map['complianceStatus'],
        ComplianceStatusResponse.fromMap,
      ),
      configurationProtectedSettings: pulumi.decodeOptional(
        map['configurationProtectedSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableHelmOperator: pulumi.decodeOptional(
        map['enableHelmOperator'],
        pulumi.decodeBool,
      ),
      helmOperatorProperties: pulumi.decodeNullableObject(
        map['helmOperatorProperties'],
        HelmOperatorPropertiesResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operatorInstanceName: pulumi.decodeOptional(
        map['operatorInstanceName'],
        pulumi.decodeString,
      ),
      operatorNamespace: pulumi.decodeOptional(
        map['operatorNamespace'],
        pulumi.decodeString,
      ),
      operatorParams: pulumi.decodeOptional(
        map['operatorParams'],
        pulumi.decodeString,
      ),
      operatorScope: pulumi.decodeOptional(
        map['operatorScope'],
        pulumi.decodeString,
      ),
      operatorType: pulumi.decodeOptional(
        map['operatorType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      repositoryPublicKey: pulumi.decodeOptional(
        map['repositoryPublicKey'],
        pulumi.decodeString,
      ),
      repositoryUrl: pulumi.decodeOptional(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      sshKnownHostsContents: pulumi.decodeOptional(
        map['sshKnownHostsContents'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
