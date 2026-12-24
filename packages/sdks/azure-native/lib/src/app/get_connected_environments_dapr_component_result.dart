// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_component_service_binding_response.dart';
import 'dapr_metadata_response.dart';
import 'secret_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnectedEnvironmentsDaprComponent.
class GetConnectedEnvironmentsDaprComponentResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Component type
  final String? componentType;

  /// Any errors that occurred during deployment or deployment validation
  final String? deploymentErrors;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Boolean describing if the component errors are ignores
  final bool? ignoreErrors;

  /// Initialization timeout
  final String? initTimeout;

  /// Component metadata
  final List<DaprMetadataResponse>? metadata;

  /// The name of the resource
  final String? name;

  /// Provisioning state of the Connected Environment Dapr Component.
  final String? provisioningState;

  /// Names of container apps that can use this Dapr component
  final List<String>? scopes;

  /// Name of a Dapr component to retrieve component secrets from
  final String? secretStoreComponent;

  /// Collection of secrets used by a Dapr component
  final List<SecretResponse>? secrets;

  /// List of container app services that are bound to the Dapr component
  final List<DaprComponentServiceBindingResponse>? serviceComponentBind;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Component version
  final String? version;

  /// Creates a new [GetConnectedEnvironmentsDaprComponentResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [componentType] Component type
  /// [deploymentErrors] Any errors that occurred during deployment or deployment validation
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [ignoreErrors] Boolean describing if the component errors are ignores
  /// [initTimeout] Initialization timeout
  /// [metadata] Component metadata
  /// [name] The name of the resource
  /// [provisioningState] Provisioning state of the Connected Environment Dapr Component.
  /// [scopes] Names of container apps that can use this Dapr component
  /// [secretStoreComponent] Name of a Dapr component to retrieve component secrets from
  /// [secrets] Collection of secrets used by a Dapr component
  /// [serviceComponentBind] List of container app services that are bound to the Dapr component
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [version] Component version
  new({
    this.azureApiVersion,
    this.componentType,
    this.deploymentErrors,
    this.id,
    bool? ignoreErrors,
    this.initTimeout,
    this.metadata,
    this.name,
    this.provisioningState,
    this.scopes,
    this.secretStoreComponent,
    this.secrets,
    this.serviceComponentBind,
    this.systemData,
    this.type,
    this.version,
  }) : ignoreErrors = ignoreErrors ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'componentType': ?componentType,
      'deploymentErrors': ?deploymentErrors,
      'id': ?id,
      'ignoreErrors': ?ignoreErrors,
      'initTimeout': ?initTimeout,
      'metadata': ?switch (metadata) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DaprMetadataResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'provisioningState': ?provisioningState,
      'scopes': ?scopes,
      'secretStoreComponent': ?secretStoreComponent,
      'secrets': ?switch (secrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SecretResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'serviceComponentBind': ?switch (serviceComponentBind) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DaprComponentServiceBindingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      componentType: pulumi.decodeOptional(
        map['componentType'],
        pulumi.decodeString,
      ),
      deploymentErrors: pulumi.decodeOptional(
        map['deploymentErrors'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ignoreErrors: pulumi.decodeOptional(
        map['ignoreErrors'],
        pulumi.decodeBool,
      ),
      initTimeout: pulumi.decodeOptional(
        map['initTimeout'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeObjectList(value, DaprMetadataResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secretStoreComponent: pulumi.decodeOptional(
        map['secretStoreComponent'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, SecretResponse.fromMap),
      ),
      serviceComponentBind: pulumi.decodeOptional(
        map['serviceComponentBind'],
        (value) => pulumi.decodeObjectList(
          value,
          DaprComponentServiceBindingResponse.fromMap,
        ),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
