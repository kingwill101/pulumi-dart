// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_machine_learning_datastore_args_doc}
/// The set of arguments for MachineLearningDatastore.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_machine_learning_datastore_args_doc}
class MachineLearningDatastoreArgs {
  /// Account Key of storage account.
  final pulumi.Input<String?>? accountKey;

  /// The name of the storage account.
  final pulumi.Input<String?>? accountName;

  /// The resource group the ADLS store belongs to. Defaults to selected resource group.
  final pulumi.Input<String?>? adlsResourceGroup;

  /// The ID of the subscription the ADLS store belongs to. Defaults to selected subscription.
  final pulumi.Input<String?>? adlsSubscriptionId;

  /// Authority url used to authenticate the user.
  final pulumi.Input<String?>? authorityUrl;

  /// The service principal's client/application ID.
  final pulumi.Input<String?>? clientId;

  /// The service principal's secret.
  final pulumi.Input<String?>? clientSecret;

  /// The name of the azure blob container.
  final pulumi.Input<String?>? containerName;

  /// Specifies datastore type.
  final pulumi.Input<dynamic> dataStoreType;

  /// The database name.
  final pulumi.Input<String?>? databaseName;

  /// The Datastore name.
  final pulumi.Input<String?>? datastoreName;

  /// The description of the datastore.
  final pulumi.Input<String?>? description;

  /// The endpoint of the server.
  final pulumi.Input<String?>? endpoint;

  /// This sets the ssl value of the server. Defaults to true if not set.
  final pulumi.Input<bool?>? enforceSSL;

  /// The file system name of the ADLS Gen2.
  final pulumi.Input<String?>? fileSystem;

  /// Include datastore secret in response.
  final pulumi.Input<bool?>? includeSecret;

  /// The name of the datastore.
  final pulumi.Input<String?>? name;

  /// The password.
  final pulumi.Input<String?>? password;

  /// The port number.
  final pulumi.Input<String?>? port;

  /// The protocol to be used
  final pulumi.Input<String?>? protocol;

  /// Name of the resource group in which workspace is located.
  final pulumi.Input<String> resourceGroupName;

  /// Determines what operations will be performed.
  final pulumi.Input<String?>? resourceUrl;

  /// Sas Token of storage account.
  final pulumi.Input<String?>? sasToken;

  /// The SQL/MySQL/PostgreSQL server name
  final pulumi.Input<String?>? serverName;

  /// The name of the file share.
  final pulumi.Input<String?>? shareName;

  /// Skip validation that ensures data can be loaded from the dataset before registration.
  final pulumi.Input<bool?>? skipValidation;

  /// The resource group of the storage account. Defaults to selected resource group
  final pulumi.Input<String?>? storageAccountResourceGroup;

  /// The subscription ID of the storage account. Defaults to selected subscription
  final pulumi.Input<String?>? storageAccountSubscriptionId;

  /// The ADLS store name.
  final pulumi.Input<String?>? storeName;

  /// The service principal Tenant ID.
  final pulumi.Input<String?>? tenantId;

  /// The user ID.
  final pulumi.Input<String?>? userId;

  /// The username of the database user.
  final pulumi.Input<String?>? userName;

  /// Name of Azure Machine Learning workspace.
  final pulumi.Input<String> workspaceName;

  /// If set to true, datastore support data access authenticated with Workspace MSI.
  final pulumi.Input<bool?>? workspaceSystemAssignedIdentity;

  /// Creates a new [MachineLearningDatastoreArgs].
  /// [accountKey] Account Key of storage account.
  /// [accountName] The name of the storage account.
  /// [adlsResourceGroup] The resource group the ADLS store belongs to. Defaults to selected resource group.
  /// [adlsSubscriptionId] The ID of the subscription the ADLS store belongs to. Defaults to selected subscription.
  /// [authorityUrl] Authority url used to authenticate the user.
  /// [clientId] The service principal's client/application ID.
  /// [clientSecret] The service principal's secret.
  /// [containerName] The name of the azure blob container.
  /// [dataStoreType] Specifies datastore type.
  /// [databaseName] The database name.
  /// [datastoreName] The Datastore name.
  /// [description] The description of the datastore.
  /// [endpoint] The endpoint of the server.
  /// [enforceSSL] This sets the ssl value of the server. Defaults to true if not set.
  /// [fileSystem] The file system name of the ADLS Gen2.
  /// [includeSecret] Include datastore secret in response.
  /// [name] The name of the datastore.
  /// [password] The password.
  /// [port] The port number.
  /// [protocol] The protocol to be used
  /// [resourceGroupName] Name of the resource group in which workspace is located.
  /// [resourceUrl] Determines what operations will be performed.
  /// [sasToken] Sas Token of storage account.
  /// [serverName] The SQL/MySQL/PostgreSQL server name
  /// [shareName] The name of the file share.
  /// [skipValidation] Skip validation that ensures data can be loaded from the dataset before registration.
  /// [storageAccountResourceGroup] The resource group of the storage account. Defaults to selected resource group
  /// [storageAccountSubscriptionId] The subscription ID of the storage account. Defaults to selected subscription
  /// [storeName] The ADLS store name.
  /// [tenantId] The service principal Tenant ID.
  /// [userId] The user ID.
  /// [userName] The username of the database user.
  /// [workspaceName] Name of Azure Machine Learning workspace.
  /// [workspaceSystemAssignedIdentity] If set to true, datastore support data access authenticated with Workspace MSI.
  new({
    this.accountKey,
    this.accountName,
    this.adlsResourceGroup,
    this.adlsSubscriptionId,
    this.authorityUrl,
    this.clientId,
    this.clientSecret,
    this.containerName,
    required this.dataStoreType,
    this.databaseName,
    this.datastoreName,
    this.description,
    this.endpoint,
    pulumi.Input<bool?>? enforceSSL,
    this.fileSystem,
    pulumi.Input<bool?>? includeSecret,
    this.name,
    this.password,
    this.port,
    this.protocol,
    required this.resourceGroupName,
    this.resourceUrl,
    this.sasToken,
    this.serverName,
    this.shareName,
    this.skipValidation,
    this.storageAccountResourceGroup,
    this.storageAccountSubscriptionId,
    this.storeName,
    this.tenantId,
    this.userId,
    this.userName,
    required this.workspaceName,
    this.workspaceSystemAssignedIdentity,
  }) : enforceSSL = enforceSSL ?? pulumi.Input.fromValue(true),
       includeSecret = includeSecret ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'accountName': ?accountName,
      'adlsResourceGroup': ?adlsResourceGroup,
      'adlsSubscriptionId': ?adlsSubscriptionId,
      'authorityUrl': ?authorityUrl,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'containerName': ?containerName,
      'dataStoreType': dataStoreType,
      'databaseName': ?databaseName,
      'datastoreName': ?datastoreName,
      'description': ?description,
      'endpoint': ?endpoint,
      'enforceSSL': ?enforceSSL,
      'fileSystem': ?fileSystem,
      'includeSecret': ?includeSecret,
      'name': ?name,
      'password': ?password,
      'port': ?port,
      'protocol': ?protocol,
      'resourceGroupName': resourceGroupName,
      'resourceUrl': ?resourceUrl,
      'sasToken': ?sasToken,
      'serverName': ?serverName,
      'shareName': ?shareName,
      'skipValidation': ?skipValidation,
      'storageAccountResourceGroup': ?storageAccountResourceGroup,
      'storageAccountSubscriptionId': ?storageAccountSubscriptionId,
      'storeName': ?storeName,
      'tenantId': ?tenantId,
      'userId': ?userId,
      'userName': ?userName,
      'workspaceName': workspaceName,
      'workspaceSystemAssignedIdentity': ?workspaceSystemAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      adlsResourceGroup: pulumi.decodeOptionalInput(
        map['adlsResourceGroup'],
        pulumi.decodeString,
      ),
      adlsSubscriptionId: pulumi.decodeOptionalInput(
        map['adlsSubscriptionId'],
        pulumi.decodeString,
      ),
      authorityUrl: pulumi.decodeOptionalInput(
        map['authorityUrl'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      dataStoreType: pulumi.decodeInput(map['dataStoreType'], (value) => value),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      datastoreName: pulumi.decodeOptionalInput(
        map['datastoreName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      enforceSSL: pulumi.decodeOptionalInput(
        map['enforceSSL'],
        pulumi.decodeBool,
      ),
      fileSystem: pulumi.decodeOptionalInput(
        map['fileSystem'],
        pulumi.decodeString,
      ),
      includeSecret: pulumi.decodeOptionalInput(
        map['includeSecret'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceUrl: pulumi.decodeOptionalInput(
        map['resourceUrl'],
        pulumi.decodeString,
      ),
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      skipValidation: pulumi.decodeOptionalInput(
        map['skipValidation'],
        pulumi.decodeBool,
      ),
      storageAccountResourceGroup: pulumi.decodeOptionalInput(
        map['storageAccountResourceGroup'],
        pulumi.decodeString,
      ),
      storageAccountSubscriptionId: pulumi.decodeOptionalInput(
        map['storageAccountSubscriptionId'],
        pulumi.decodeString,
      ),
      storeName: pulumi.decodeOptionalInput(
        map['storeName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
      workspaceSystemAssignedIdentity: pulumi.decodeOptionalInput(
        map['workspaceSystemAssignedIdentity'],
        pulumi.decodeBool,
      ),
    );
  }
}
