// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_linked_service_kusto_linked_service_kusto_args_doc}
/// The set of arguments for LinkedServiceKusto.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_kusto_linked_service_kusto_args_doc}
class const LinkedServiceKustoArgs({
  /// A map of additional properties to associate with the Data Factory Linked Service.
  ///
  /// The following supported arguments are specific to Azure Kusto Linked Service:
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Linked Service.
  final pulumi.Input<List<String>?>? annotations,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Linked Service.
  final pulumi.Input<String?>? description,

  /// The integration runtime reference to associate with the Data Factory Linked Service.
  final pulumi.Input<String?>? integrationRuntimeName,

  /// The Kusto Database Name.
  required final pulumi.Input<String> kustoDatabaseName,

  /// The URI of the Kusto Cluster endpoint.
  required final pulumi.Input<String> kustoEndpoint,

  /// Specifies the name of the Data Factory Linked Service. Changing this forces a new resource to be created. Must be unique within a data factory. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Linked Service.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The service principal id in which to authenticate against the Kusto Database.
  final pulumi.Input<String?>? servicePrincipalId,

  /// The service principal key in which to authenticate against the Kusto Database.
  final pulumi.Input<String?>? servicePrincipalKey,

  /// The service principal tenant id or name in which to authenticate against the Kusto Database.
  ///
  /// &gt; **Note:** If `servicePrincipalId` is used, `servicePrincipalKey` and `tenant` is also required.
  ///
  /// &gt; **Note:** One of Managed Identity authentication and Service Principal authentication must be set.
  final pulumi.Input<String?>? tenant,

  /// Whether to use the Data Factory's managed identity to authenticate against the Kusto Database.
  final pulumi.Input<bool?>? useManagedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'integrationRuntimeName': ?integrationRuntimeName,
      'kustoDatabaseName': kustoDatabaseName,
      'kustoEndpoint': kustoEndpoint,
      'name': ?name,
      'parameters': ?parameters,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'tenant': ?tenant,
      'useManagedIdentity': ?useManagedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      kustoDatabaseName: pulumi.decodeInput(
        map['kustoDatabaseName'],
        pulumi.decodeString,
      ),
      kustoEndpoint: pulumi.decodeInput(
        map['kustoEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        pulumi.decodeString,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
      useManagedIdentity: pulumi.decodeOptionalInput(
        map['useManagedIdentity'],
        pulumi.decodeBool,
      ),
    );
  }
}
