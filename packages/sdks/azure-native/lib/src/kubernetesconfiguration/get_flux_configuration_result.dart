// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_definition_response.dart';
import 'bucket_definition_response.dart';
import 'git_repository_definition_response.dart';
import 'kustomization_definition_response.dart';
import 'object_status_definition_response.dart';
import 'system_data_response.dart';

/// Result data returned by getFluxConfiguration.
class GetFluxConfigurationResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Parameters to reconcile to the AzureBlob source kind type.
  final AzureBlobDefinitionResponse? azureBlob;

  /// Parameters to reconcile to the Bucket source kind type.
  final BucketDefinitionResponse? bucket;

  /// Combined status of the Flux Kubernetes resources created by the fluxConfiguration or created by the managed objects.
  final String? complianceState;

  /// Key-value pairs of protected configuration settings for the configuration
  final Map<String, String>? configurationProtectedSettings;

  /// Error message returned to the user in the case of provisioning failure.
  final String? errorMessage;

  /// Parameters to reconcile to the GitRepository source kind type.
  final GitRepositoryDefinitionResponse? gitRepository;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Array of kustomizations used to reconcile the artifact pulled by the source type on the cluster.
  final Map<String, KustomizationDefinitionResponse>? kustomizations;

  /// The name of the resource
  final String? name;

  /// The namespace to which this configuration is installed to. Maximum of 253 lower case alphanumeric characters, hyphen and period only.
  final String? namespace;

  /// Status of the creation of the fluxConfiguration.
  final String? provisioningState;

  /// Maximum duration to wait for flux configuration reconciliation. E.g PT1H, PT5M, P1D
  final String? reconciliationWaitDuration;

  /// Public Key associated with this fluxConfiguration (either generated within the cluster or provided by the user).
  final String? repositoryPublicKey;

  /// Scope at which the operator will be installed.
  final String? scope;

  /// Source Kind to pull the configuration data from.
  final String? sourceKind;

  /// Branch and/or SHA of the source commit synced with the cluster.
  final String? sourceSyncedCommitId;

  /// Datetime the fluxConfiguration synced its source on the cluster.
  final String? sourceUpdatedAt;

  /// Datetime the fluxConfiguration synced its status on the cluster with Azure.
  final String? statusUpdatedAt;

  /// Statuses of the Flux Kubernetes resources created by the fluxConfiguration or created by the managed objects provisioned by the fluxConfiguration.
  final List<ObjectStatusDefinitionResponse>? statuses;

  /// Whether this configuration should suspend its reconciliation of its kustomizations and sources.
  final bool? suspend;

  /// Top level metadata https://github.com/Azure/azure-resource-manager-rpc/blob/master/v1.0/common-api-contracts.md#system-metadata-for-all-azure-resources
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Whether flux configuration deployment should wait for cluster to reconcile the kustomizations.
  final bool? waitForReconciliation;

  /// Creates a new [GetFluxConfigurationResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [azureBlob] Parameters to reconcile to the AzureBlob source kind type.
  /// [bucket] Parameters to reconcile to the Bucket source kind type.
  /// [complianceState] Combined status of the Flux Kubernetes resources created by the fluxConfiguration or created by the managed objects.
  /// [configurationProtectedSettings] Key-value pairs of protected configuration settings for the configuration
  /// [errorMessage] Error message returned to the user in the case of provisioning failure.
  /// [gitRepository] Parameters to reconcile to the GitRepository source kind type.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [kustomizations] Array of kustomizations used to reconcile the artifact pulled by the source type on the cluster.
  /// [name] The name of the resource
  /// [namespace] The namespace to which this configuration is installed to. Maximum of 253 lower case alphanumeric characters, hyphen and period only.
  /// [provisioningState] Status of the creation of the fluxConfiguration.
  /// [reconciliationWaitDuration] Maximum duration to wait for flux configuration reconciliation. E.g PT1H, PT5M, P1D
  /// [repositoryPublicKey] Public Key associated with this fluxConfiguration (either generated within the cluster or provided by the user).
  /// [scope] Scope at which the operator will be installed.
  /// [sourceKind] Source Kind to pull the configuration data from.
  /// [sourceSyncedCommitId] Branch and/or SHA of the source commit synced with the cluster.
  /// [sourceUpdatedAt] Datetime the fluxConfiguration synced its source on the cluster.
  /// [statusUpdatedAt] Datetime the fluxConfiguration synced its status on the cluster with Azure.
  /// [statuses] Statuses of the Flux Kubernetes resources created by the fluxConfiguration or created by the managed objects provisioned by the fluxConfiguration.
  /// [suspend] Whether this configuration should suspend its reconciliation of its kustomizations and sources.
  /// [systemData] Top level metadata https://github.com/Azure/azure-resource-manager-rpc/blob/master/v1.0/common-api-contracts.md#system-metadata-for-all-azure-resources
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [waitForReconciliation] Whether flux configuration deployment should wait for cluster to reconcile the kustomizations.
  new({
    this.azureApiVersion,
    this.azureBlob,
    this.bucket,
    this.complianceState,
    this.configurationProtectedSettings,
    this.errorMessage,
    this.gitRepository,
    this.id,
    this.kustomizations,
    this.name,
    String? namespace,
    this.provisioningState,
    this.reconciliationWaitDuration,
    this.repositoryPublicKey,
    this.scope,
    String? sourceKind,
    this.sourceSyncedCommitId,
    this.sourceUpdatedAt,
    this.statusUpdatedAt,
    this.statuses,
    bool? suspend,
    this.systemData,
    this.type,
    this.waitForReconciliation,
  }) : namespace = namespace ?? 'default',
       sourceKind = sourceKind ?? 'GitRepository',
       suspend = suspend ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureBlob': ?azureBlob?.toMap(),
      'bucket': ?bucket?.toMap(),
      'complianceState': ?complianceState,
      'configurationProtectedSettings': ?configurationProtectedSettings,
      'errorMessage': ?errorMessage,
      'gitRepository': ?gitRepository?.toMap(),
      'id': ?id,
      'kustomizations': ?switch (kustomizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            KustomizationDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'namespace': ?namespace,
      'provisioningState': ?provisioningState,
      'reconciliationWaitDuration': ?reconciliationWaitDuration,
      'repositoryPublicKey': ?repositoryPublicKey,
      'scope': ?scope,
      'sourceKind': ?sourceKind,
      'sourceSyncedCommitId': ?sourceSyncedCommitId,
      'sourceUpdatedAt': ?sourceUpdatedAt,
      'statusUpdatedAt': ?statusUpdatedAt,
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ObjectStatusDefinitionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'suspend': ?suspend,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'waitForReconciliation': ?waitForReconciliation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureBlob: pulumi.decodeNullableObject(
        map['azureBlob'],
        AzureBlobDefinitionResponse.fromMap,
      ),
      bucket: pulumi.decodeNullableObject(
        map['bucket'],
        BucketDefinitionResponse.fromMap,
      ),
      complianceState: pulumi.decodeOptional(
        map['complianceState'],
        pulumi.decodeString,
      ),
      configurationProtectedSettings: pulumi.decodeOptional(
        map['configurationProtectedSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      gitRepository: pulumi.decodeNullableObject(
        map['gitRepository'],
        GitRepositoryDefinitionResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kustomizations: pulumi.decodeOptional(
        map['kustomizations'],
        (value) => pulumi.decodeObjectMap(
          value,
          KustomizationDefinitionResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptional(map['namespace'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reconciliationWaitDuration: pulumi.decodeOptional(
        map['reconciliationWaitDuration'],
        pulumi.decodeString,
      ),
      repositoryPublicKey: pulumi.decodeOptional(
        map['repositoryPublicKey'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      sourceKind: pulumi.decodeOptional(map['sourceKind'], pulumi.decodeString),
      sourceSyncedCommitId: pulumi.decodeOptional(
        map['sourceSyncedCommitId'],
        pulumi.decodeString,
      ),
      sourceUpdatedAt: pulumi.decodeOptional(
        map['sourceUpdatedAt'],
        pulumi.decodeString,
      ),
      statusUpdatedAt: pulumi.decodeOptional(
        map['statusUpdatedAt'],
        pulumi.decodeString,
      ),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          ObjectStatusDefinitionResponse.fromMap,
        ),
      ),
      suspend: pulumi.decodeOptional(map['suspend'], pulumi.decodeBool),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      waitForReconciliation: pulumi.decodeOptional(
        map['waitForReconciliation'],
        pulumi.decodeBool,
      ),
    );
  }
}
