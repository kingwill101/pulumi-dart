import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';
import 'credential_reference_response.dart';
import 'integration_runtime_reference_response.dart';
import 'parameter_specification_response.dart';
import 'secure_string_response.dart';

/// Azure Databricks linked service.
class const AzureDatabricksLinkedServiceResponse({
  /// Access token for databricks REST API. Refer to https://docs.azuredatabricks.net/api/latest/authentication.html. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? accessToken,

  /// List of tags that can be used for describing the linked service.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Required to specify MSI, if using Workspace resource id for databricks REST API. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? authentication,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? connectVia,

  /// The credential reference containing authentication information.
  final pulumi.Input<CredentialReferenceResponse?>? credential,

  /// The data security mode for the Databricks Cluster. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? dataSecurityMode,

  /// Linked service description.
  final pulumi.Input<String?>? description,

  /// &lt;REGION&gt;.azuredatabricks.net, domain name of your Databricks deployment. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> domain,

  /// The encrypted credential used for authentication. Credentials are encrypted using the integration runtime credential manager. Type: string.
  final pulumi.Input<String?>? encryptedCredential,

  /// The id of an existing interactive cluster that will be used for all runs of this activity. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? existingClusterId,

  /// The id of an existing instance pool that will be used for all runs of this activity. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? instancePoolId,

  /// Additional tags for cluster resources. This property is ignored in instance pool configurations.
  final pulumi.Input<dynamic>? newClusterCustomTags,

  /// The driver node type for the new job cluster. This property is ignored in instance pool configurations. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? newClusterDriverNodeType,

  /// Enable the elastic disk on the new cluster. This property is now ignored, and takes the default elastic disk behavior in Databricks (elastic disks are always enabled). Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? newClusterEnableElasticDisk,

  /// User-defined initialization scripts for the new cluster. Type: array of strings (or Expression with resultType array of strings).
  final pulumi.Input<dynamic>? newClusterInitScripts,

  /// Specify a location to deliver Spark driver, worker, and event logs. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? newClusterLogDestination,

  /// The node type of the new job cluster. This property is required if newClusterVersion is specified and instancePoolId is not specified. If instancePoolId is specified, this property is ignored. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? newClusterNodeType,

  /// If not using an existing interactive cluster, this specifies the number of worker nodes to use for the new job cluster or instance pool. For new job clusters, this a string-formatted Int32, like '1' means numOfWorker is 1 or '1:10' means auto-scale from 1 (min) to 10 (max). For instance pools, this is a string-formatted Int32, and can only specify a fixed number of worker nodes, such as '2'. Required if newClusterVersion is specified. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? newClusterNumOfWorker,

  /// A set of optional, user-specified Spark configuration key-value pairs.
  final pulumi.Input<dynamic>? newClusterSparkConf,

  /// A set of optional, user-specified Spark environment variables key-value pairs.
  final pulumi.Input<dynamic>? newClusterSparkEnvVars,

  /// If not using an existing interactive cluster, this specifies the Spark version of a new job cluster or instance pool nodes created for each run of this activity. Required if instancePoolId is specified. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? newClusterVersion,

  /// Parameters for linked service.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// The policy id for limiting the ability to configure clusters based on a user defined set of rules. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? policyId,

  /// Type of linked service.
  /// Expected value is 'AzureDatabricks'.
  required final pulumi.Input<String> type,

  /// Version of the linked service.
  final pulumi.Input<String?>? version,

  /// Workspace resource id for databricks REST API. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? workspaceResourceId,
}) {
  /// Typed view of [accessToken].
  pulumi.Output<AzureDatabricksLinkedServiceResponseAccessTokenUnion?>?
  get accessTokenValue => switch (accessToken) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureDatabricksLinkedServiceResponseAccessTokenUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureDatabricksLinkedServiceResponseAccessTokenUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'annotations': ?annotations,
      'authentication': ?authentication,
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialReferenceResponse,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'dataSecurityMode': ?dataSecurityMode,
      'description': ?description,
      'domain': domain,
      'encryptedCredential': ?encryptedCredential,
      'existingClusterId': ?existingClusterId,
      'instancePoolId': ?instancePoolId,
      'newClusterCustomTags': ?newClusterCustomTags,
      'newClusterDriverNodeType': ?newClusterDriverNodeType,
      'newClusterEnableElasticDisk': ?newClusterEnableElasticDisk,
      'newClusterInitScripts': ?newClusterInitScripts,
      'newClusterLogDestination': ?newClusterLogDestination,
      'newClusterNodeType': ?newClusterNodeType,
      'newClusterNumOfWorker': ?newClusterNumOfWorker,
      'newClusterSparkConf': ?newClusterSparkConf,
      'newClusterSparkEnvVars': ?newClusterSparkEnvVars,
      'newClusterVersion': ?newClusterVersion,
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
      'policyId': ?policyId,
      'type': type,
      'version': ?version,
      'workspaceResourceId': ?workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        (value) => value,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        (value) => value,
      ),
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialReferenceResponse.fromMap,
      ),
      dataSecurityMode: pulumi.decodeOptionalInput(
        map['dataSecurityMode'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeInput(map['domain'], (value) => value),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      existingClusterId: pulumi.decodeOptionalInput(
        map['existingClusterId'],
        (value) => value,
      ),
      instancePoolId: pulumi.decodeOptionalInput(
        map['instancePoolId'],
        (value) => value,
      ),
      newClusterCustomTags: pulumi.decodeOptionalInput(
        map['newClusterCustomTags'],
        (value) => value,
      ),
      newClusterDriverNodeType: pulumi.decodeOptionalInput(
        map['newClusterDriverNodeType'],
        (value) => value,
      ),
      newClusterEnableElasticDisk: pulumi.decodeOptionalInput(
        map['newClusterEnableElasticDisk'],
        (value) => value,
      ),
      newClusterInitScripts: pulumi.decodeOptionalInput(
        map['newClusterInitScripts'],
        (value) => value,
      ),
      newClusterLogDestination: pulumi.decodeOptionalInput(
        map['newClusterLogDestination'],
        (value) => value,
      ),
      newClusterNodeType: pulumi.decodeOptionalInput(
        map['newClusterNodeType'],
        (value) => value,
      ),
      newClusterNumOfWorker: pulumi.decodeOptionalInput(
        map['newClusterNumOfWorker'],
        (value) => value,
      ),
      newClusterSparkConf: pulumi.decodeOptionalInput(
        map['newClusterSparkConf'],
        (value) => value,
      ),
      newClusterSparkEnvVars: pulumi.decodeOptionalInput(
        map['newClusterSparkEnvVars'],
        (value) => value,
      ),
      newClusterVersion: pulumi.decodeOptionalInput(
        map['newClusterVersion'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      policyId: pulumi.decodeOptionalInput(map['policyId'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AzureDatabricksLinkedServiceResponseAccessTokenUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureDatabricksLinkedServiceResponseAccessTokenUnion item => item,
    AzureKeyVaultSecretReferenceResponse item =>
      AzureDatabricksLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        item,
      ),
    SecureStringResponse item =>
      AzureDatabricksLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureDatabricksLinkedServiceResponseAccessTokenUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureDatabricksLinkedServiceResponseAccessTokenUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureKeyVaultSecret' =>
      AzureDatabricksLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
        AzureKeyVaultSecretReferenceResponse.fromMap(map),
      ),
    'SecureString' =>
      AzureDatabricksLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(
        SecureStringResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureDatabricksLinkedServiceResponseAccessTokenUnion discriminator',
    ),
  };
}

final class const AzureDatabricksLinkedServiceResponseAccessTokenUnionAsAzureKeyVaultSecretReferenceResponse(
  final AzureKeyVaultSecretReferenceResponse value,
) extends AzureDatabricksLinkedServiceResponseAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureKeyVaultSecret',
    ...value.toMap(),
  };
}

final class const AzureDatabricksLinkedServiceResponseAccessTokenUnionAsSecureStringResponse(
  final SecureStringResponse value,
) extends AzureDatabricksLinkedServiceResponseAccessTokenUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureString', ...value.toMap()};
}
