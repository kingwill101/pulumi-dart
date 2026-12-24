import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'credential_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'linked_service_reference_response.dart';
import 'parameter_specification_response.dart';
import 'script_action_response.dart';
import 'secure_string_response.dart';

/// HDInsight ondemand linked service.
class const HDInsightOnDemandLinkedServiceResponse({
  /// Specifies additional storage accounts for the HDInsight linked service so that the Data Factory service can register them on your behalf.
  final pulumi.Input<List<LinkedServiceReferenceResponse>?>?
  additionalLinkedServiceNames,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The prefix of cluster name, postfix will be distinct with timestamp. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clusterNamePrefix,

  /// The password to access the cluster.
  final pulumi.Input<dynamic>? clusterPassword,

  /// The resource group where the cluster belongs. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> clusterResourceGroup,

  /// HDInsight On-demand cluster resource group authentication type.
  final pulumi.Input<String?>? clusterResourceGroupAuthType,

  /// Number of worker/data nodes in the cluster. Suggestion value: 4. Type: int (or Expression with resultType int).
  required final pulumi.Input<dynamic> clusterSize,

  /// The password to SSH remotely connect cluster’s node (for Linux).
  final pulumi.Input<dynamic>? clusterSshPassword,

  /// The username to SSH remotely connect to cluster’s node (for Linux). Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clusterSshUserName,

  /// The cluster type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clusterType,

  /// The username to access the cluster. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? clusterUserName,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// Specifies the core configuration parameters (as in core-site.xml) for the HDInsight cluster to be created.
  final pulumi.Input<dynamic>? coreConfiguration,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// Specifies the size of the data node for the HDInsight cluster.
  final pulumi.Input<dynamic>? dataNodeSize,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// Specifies the HBase configuration parameters (hbase-site.xml) for the HDInsight cluster.
  final pulumi.Input<dynamic>? hBaseConfiguration,

  /// The name of Azure SQL linked service that point to the HCatalog database. The on-demand HDInsight cluster is created by using the Azure SQL database as the metastore.
  final pulumi.Input<LinkedServiceReferenceResponse?>?
  hcatalogLinkedServiceName,

  /// Specifies the HDFS configuration parameters (hdfs-site.xml) for the HDInsight cluster.
  final pulumi.Input<dynamic>? hdfsConfiguration,

  /// Specifies the size of the head node for the HDInsight cluster.
  final pulumi.Input<dynamic>? headNodeSize,

  /// Specifies the hive configuration parameters (hive-site.xml) for the HDInsight cluster.
  final pulumi.Input<dynamic>? hiveConfiguration,

  /// The customer’s subscription to host the cluster. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> hostSubscriptionId,

  /// Azure Storage linked service to be used by the on-demand cluster for storing and processing data.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// Specifies the MapReduce configuration parameters (mapred-site.xml) for the HDInsight cluster.
  final pulumi.Input<dynamic>? mapReduceConfiguration,

  /// Specifies the Oozie configuration parameters (oozie-site.xml) for the HDInsight cluster.
  final pulumi.Input<dynamic>? oozieConfiguration,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Custom script actions to run on HDI ondemand cluster once it's up. Please refer to https://docs.microsoft.com/en-us/azure/hdinsight/hdinsight-hadoop-customize-cluster-linux?toc=%2Fen-us%2Fazure%2Fhdinsight%2Fr-server%2FTOC.json&bc=%2Fen-us%2Fazure%2Fbread%2Ftoc.json#understanding-script-actions.
  final pulumi.Input<List<ScriptActionResponse>?>? scriptActions,

  /// The service principal id for the hostSubscriptionId. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The key for the service principal id.
  final pulumi.Input<dynamic>? servicePrincipalKey,

  /// The version of spark if the cluster type is 'spark'. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sparkVersion,

  /// Specifies the Storm configuration parameters (storm-site.xml) for the HDInsight cluster.
  final pulumi.Input<dynamic>? stormConfiguration,

  /// The ARM resource ID for the subnet in the vNet. If virtualNetworkId was specified, then this property is required. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? subnetName,

  /// The Tenant id/name to which the service principal belongs. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> tenant,

  /// The allowed idle time for the on-demand HDInsight cluster. Specifies how long the on-demand HDInsight cluster stays alive after completion of an activity run if there are no other active jobs in the cluster. The minimum value is 5 mins. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> timeToLive,

  /// Type of linked service.
  /// Expected value is 'HDInsightOnDemand'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  required final pulumi.Input<String> version,

  /// The ARM resource ID for the vNet to which the cluster should be joined after creation. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? virtualNetworkId,

  /// Specifies the Yarn configuration parameters (yarn-site.xml) for the HDInsight cluster.
  final pulumi.Input<dynamic>? yarnConfiguration,

  /// Specifies the size of the Zoo Keeper node for the HDInsight cluster.
  final pulumi.Input<dynamic>? zookeeperNodeSize,
}) {
  /// Typed view of [clusterPassword].
  pulumi.Output<HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion?>?
  get clusterPasswordValue => switch (clusterPassword) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion?
      >(
        input,
        (value) => value == null
            ? null
            : HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [clusterSshPassword].
  pulumi.Output<HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion?>?
  get clusterSshPasswordValue => switch (clusterSshPassword) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion?
      >(
        input,
        (value) => value == null
            ? null
            : HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [servicePrincipalKey].
  pulumi.Output<
    HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion?
  >?
  get servicePrincipalKeyValue => switch (servicePrincipalKey) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLinkedServiceNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedServiceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            additionalLinkedServiceNames,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedServiceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'annotations': ?annotations,
      'clusterNamePrefix': ?clusterNamePrefix,
      'clusterPassword': ?clusterPassword,
      'clusterResourceGroup': clusterResourceGroup,
      'clusterResourceGroupAuthType': ?clusterResourceGroupAuthType,
      'clusterSize': clusterSize,
      'clusterSshPassword': ?clusterSshPassword,
      'clusterSshUserName': ?clusterSshUserName,
      'clusterType': ?clusterType,
      'clusterUserName': ?clusterUserName,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'coreConfiguration': ?coreConfiguration,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'dataNodeSize': ?dataNodeSize,
      'description': ?description,
      'encryptedCredential': ?encryptedCredential,
      'hBaseConfiguration': ?hBaseConfiguration,
      'hcatalogLinkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(hcatalogLinkedServiceName, (value) => value.toMap()),
      'hdfsConfiguration': ?hdfsConfiguration,
      'headNodeSize': ?headNodeSize,
      'hiveConfiguration': ?hiveConfiguration,
      'hostSubscriptionId': hostSubscriptionId,
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'mapReduceConfiguration': ?mapReduceConfiguration,
      'oozieConfiguration': ?oozieConfiguration,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecificationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecificationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scriptActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScriptActionResponse>,
            List<Map<String, dynamic>>
          >(
            scriptActions,
            (value) =>
                pulumi.Input.encodeList<
                  ScriptActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'sparkVersion': ?sparkVersion,
      'stormConfiguration': ?stormConfiguration,
      'subnetName': ?subnetName,
      'tenant': tenant,
      'timeToLive': timeToLive,
      'type': type,
      'version': version,
      'virtualNetworkId': ?virtualNetworkId,
      'yarnConfiguration': ?yarnConfiguration,
      'zookeeperNodeSize': ?zookeeperNodeSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLinkedServiceNames: pulumi.decodeOptionalInput(
        map['additionalLinkedServiceNames'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkedServiceReferenceResponse.fromMap,
        ),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      clusterNamePrefix: pulumi.decodeOptionalInput(
        map['clusterNamePrefix'],
        (value) => value,
      ),
      clusterPassword: pulumi.decodeOptionalInput(
        map['clusterPassword'],
        (value) => value,
      ),
      clusterResourceGroup: pulumi.decodeInput(
        map['clusterResourceGroup'],
        (value) => value,
      ),
      clusterResourceGroupAuthType: pulumi.decodeOptionalInput(
        map['clusterResourceGroupAuthType'],
        pulumi.decodeString,
      ),
      clusterSize: pulumi.decodeInput(map['clusterSize'], (value) => value),
      clusterSshPassword: pulumi.decodeOptionalInput(
        map['clusterSshPassword'],
        (value) => value,
      ),
      clusterSshUserName: pulumi.decodeOptionalInput(
        map['clusterSshUserName'],
        (value) => value,
      ),
      clusterType: pulumi.decodeOptionalInput(
        map['clusterType'],
        (value) => value,
      ),
      clusterUserName: pulumi.decodeOptionalInput(
        map['clusterUserName'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      coreConfiguration: pulumi.decodeOptionalInput(
        map['coreConfiguration'],
        (value) => value,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      dataNodeSize: pulumi.decodeOptionalInput(
        map['dataNodeSize'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      hBaseConfiguration: pulumi.decodeOptionalInput(
        map['hBaseConfiguration'],
        (value) => value,
      ),
      hcatalogLinkedServiceName: pulumi.decodeOptionalObjectInput(
        map['hcatalogLinkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      hdfsConfiguration: pulumi.decodeOptionalInput(
        map['hdfsConfiguration'],
        (value) => value,
      ),
      headNodeSize: pulumi.decodeOptionalInput(
        map['headNodeSize'],
        (value) => value,
      ),
      hiveConfiguration: pulumi.decodeOptionalInput(
        map['hiveConfiguration'],
        (value) => value,
      ),
      hostSubscriptionId: pulumi.decodeInput(
        map['hostSubscriptionId'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      mapReduceConfiguration: pulumi.decodeOptionalInput(
        map['mapReduceConfiguration'],
        (value) => value,
      ),
      oozieConfiguration: pulumi.decodeOptionalInput(
        map['oozieConfiguration'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      scriptActions: pulumi.decodeOptionalInput(
        map['scriptActions'],
        (value) => pulumi.decodeObjectList(value, ScriptActionResponse.fromMap),
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        (value) => value,
      ),
      sparkVersion: pulumi.decodeOptionalInput(
        map['sparkVersion'],
        (value) => value,
      ),
      stormConfiguration: pulumi.decodeOptionalInput(
        map['stormConfiguration'],
        (value) => value,
      ),
      subnetName: pulumi.decodeOptionalInput(
        map['subnetName'],
        (value) => value,
      ),
      tenant: pulumi.decodeInput(map['tenant'], (value) => value),
      timeToLive: pulumi.decodeInput(map['timeToLive'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        (value) => value,
      ),
      yarnConfiguration: pulumi.decodeOptionalInput(
        map['yarnConfiguration'],
        (value) => value,
      ),
      zookeeperNodeSize: pulumi.decodeOptionalInput(
        map['zookeeperNodeSize'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      HDInsightOnDemandLinkedServiceResponseClusterPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      HDInsightOnDemandLinkedServiceResponseClusterPasswordUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      HDInsightOnDemandLinkedServiceResponseClusterPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      HDInsightOnDemandLinkedServiceResponseClusterPasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion discriminator',
    ),
  };
}

final class const HDInsightOnDemandLinkedServiceResponseClusterPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const HDInsightOnDemandLinkedServiceResponseClusterPasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends HDInsightOnDemandLinkedServiceResponseClusterPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion discriminator',
    ),
  };
}

final class const HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends HDInsightOnDemandLinkedServiceResponseClusterSshPasswordUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion discriminator',
    ),
  };
}

final class const HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends HDInsightOnDemandLinkedServiceResponseServicePrincipalKeyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
