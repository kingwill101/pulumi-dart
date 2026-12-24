// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_sku_response.dart';
import 'language_extensions_list_response.dart';
import 'optimized_autoscale_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKustoPool.
class GetKustoPoolResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The Kusto Pool data ingestion URI.
  final String? dataIngestionUri;

  /// A boolean value that indicates if the purge operations are enabled.
  final bool? enablePurge;

  /// A boolean value that indicates if the streaming ingest is enabled.
  final bool? enableStreamingIngest;

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// List of the Kusto Pool's language extensions.
  final LanguageExtensionsListResponse? languageExtensions;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// Optimized auto scale definition.
  final OptimizedAutoscaleResponse? optimizedAutoscale;

  /// The provisioned state of the resource.
  final String? provisioningState;

  /// The SKU of the kusto pool.
  final AzureSkuResponse? sku;

  /// The state of the resource.
  final String? state;

  /// The reason for the Kusto Pool's current state.
  final String? stateReason;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The Kusto Pool URI.
  final String? uri;

  /// The workspace unique identifier.
  final String? workspaceUID;

  /// Creates a new [GetKustoPoolResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [dataIngestionUri] The Kusto Pool data ingestion URI.
  /// [enablePurge] A boolean value that indicates if the purge operations are enabled.
  /// [enableStreamingIngest] A boolean value that indicates if the streaming ingest is enabled.
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [languageExtensions] List of the Kusto Pool's language extensions.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [optimizedAutoscale] Optimized auto scale definition.
  /// [provisioningState] The provisioned state of the resource.
  /// [sku] The SKU of the kusto pool.
  /// [state] The state of the resource.
  /// [stateReason] The reason for the Kusto Pool's current state.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [uri] The Kusto Pool URI.
  /// [workspaceUID] The workspace unique identifier.
  new({
    this.azureApiVersion,
    this.dataIngestionUri,
    bool? enablePurge,
    bool? enableStreamingIngest,
    this.etag,
    this.id,
    this.languageExtensions,
    this.location,
    this.name,
    this.optimizedAutoscale,
    this.provisioningState,
    this.sku,
    this.state,
    this.stateReason,
    this.systemData,
    this.tags,
    this.type,
    this.uri,
    this.workspaceUID,
  }) : enablePurge = enablePurge ?? false,
       enableStreamingIngest = enableStreamingIngest ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataIngestionUri': ?dataIngestionUri,
      'enablePurge': ?enablePurge,
      'enableStreamingIngest': ?enableStreamingIngest,
      'etag': ?etag,
      'id': ?id,
      'languageExtensions': ?languageExtensions?.toMap(),
      'location': ?location,
      'name': ?name,
      'optimizedAutoscale': ?optimizedAutoscale?.toMap(),
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'state': ?state,
      'stateReason': ?stateReason,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uri': ?uri,
      'workspaceUID': ?workspaceUID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataIngestionUri: pulumi.decodeOptional(
        map['dataIngestionUri'],
        pulumi.decodeString,
      ),
      enablePurge: pulumi.decodeOptional(map['enablePurge'], pulumi.decodeBool),
      enableStreamingIngest: pulumi.decodeOptional(
        map['enableStreamingIngest'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      languageExtensions: pulumi.decodeNullableObject(
        map['languageExtensions'],
        LanguageExtensionsListResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      optimizedAutoscale: pulumi.decodeNullableObject(
        map['optimizedAutoscale'],
        OptimizedAutoscaleResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], AzureSkuResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
      workspaceUID: pulumi.decodeOptional(
        map['workspaceUID'],
        pulumi.decodeString,
      ),
    );
  }
}
