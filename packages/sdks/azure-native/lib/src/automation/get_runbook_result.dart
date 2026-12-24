// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link_response.dart';
import 'runbook_draft_response.dart';
import 'runbook_parameter_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRunbook.
class const GetRunbookResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets or sets the draft runbook properties.
  final RunbookDraftResponse? draft,

  /// Gets or sets the etag of the resource.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets the job count of the runbook.
  final int? jobCount,

  /// Gets or sets the last modified by.
  final String? lastModifiedBy,

  /// Gets or sets the last modified time.
  final String? lastModifiedTime,

  /// The geo-location where the resource lives
  final String? location,

  /// Gets or sets the option to log activity trace of the runbook.
  final int? logActivityTrace,

  /// Gets or sets progress log option.
  final bool? logProgress,

  /// Gets or sets verbose log option.
  final bool? logVerbose,

  /// The name of the resource
  final String? name,

  /// Gets or sets the runbook output types.
  final List<String>? outputTypes,

  /// Gets or sets the runbook parameters.
  final Map<String, RunbookParameterResponse>? parameters,

  /// Gets or sets the provisioning state of the runbook.
  final String? provisioningState,

  /// Gets or sets the published runbook content link.
  final ContentLinkResponse? publishContentLink,

  /// Gets or sets the type of the runbook.
  final String? runbookType,

  /// Runtime Environment of the runbook execution.
  final String? runtimeEnvironment,

  /// Gets or sets the state of the runbook.
  final String? state,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'description': ?description,
      'draft': ?draft?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'jobCount': ?jobCount,
      'lastModifiedBy': ?lastModifiedBy,
      'lastModifiedTime': ?lastModifiedTime,
      'location': ?location,
      'logActivityTrace': ?logActivityTrace,
      'logProgress': ?logProgress,
      'logVerbose': ?logVerbose,
      'name': ?name,
      'outputTypes': ?outputTypes,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            RunbookParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publishContentLink': ?publishContentLink?.toMap(),
      'runbookType': ?runbookType,
      'runtimeEnvironment': ?runtimeEnvironment,
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      draft: pulumi.decodeNullableObject(
        map['draft'],
        RunbookDraftResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jobCount: pulumi.decodeOptional(map['jobCount'], pulumi.decodeInt),
      lastModifiedBy: pulumi.decodeOptional(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logActivityTrace: pulumi.decodeOptional(
        map['logActivityTrace'],
        pulumi.decodeInt,
      ),
      logProgress: pulumi.decodeOptional(map['logProgress'], pulumi.decodeBool),
      logVerbose: pulumi.decodeOptional(map['logVerbose'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputTypes: pulumi.decodeOptional(
        map['outputTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, RunbookParameterResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publishContentLink: pulumi.decodeNullableObject(
        map['publishContentLink'],
        ContentLinkResponse.fromMap,
      ),
      runbookType: pulumi.decodeOptional(
        map['runbookType'],
        pulumi.decodeString,
      ),
      runtimeEnvironment: pulumi.decodeOptional(
        map['runtimeEnvironment'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
