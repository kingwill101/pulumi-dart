// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hunt_owner_response.dart';
import 'system_data_response.dart';

/// Result data returned by getHunt.
class GetHuntResult {
  /// A list of mitre attack tactics the hunt is associated with
  final List<String>? attackTactics;

  /// A list of a mitre attack techniques the hunt is associated with
  final List<String>? attackTechniques;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The description of the hunt
  final String? description;

  /// The display name of the hunt
  final String? displayName;

  /// Etag of the azure resource
  final String? etag;

  /// The hypothesis status of the hunt.
  final String? hypothesisStatus;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// List of labels relevant to this hunt
  final List<String>? labels;

  /// The name of the resource
  final String? name;

  /// Describes a user that the hunt is assigned to
  final HuntOwnerResponse? owner;

  /// The status of the hunt.
  final String? status;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetHuntResult].
  /// [attackTactics] A list of mitre attack tactics the hunt is associated with
  /// [attackTechniques] A list of a mitre attack techniques the hunt is associated with
  /// [azureApiVersion] The Azure API version of the resource.
  /// [description] The description of the hunt
  /// [displayName] The display name of the hunt
  /// [etag] Etag of the azure resource
  /// [hypothesisStatus] The hypothesis status of the hunt.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [labels] List of labels relevant to this hunt
  /// [name] The name of the resource
  /// [owner] Describes a user that the hunt is assigned to
  /// [status] The status of the hunt.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.attackTactics,
    this.attackTechniques,
    this.azureApiVersion,
    this.description,
    this.displayName,
    this.etag,
    String? hypothesisStatus,
    this.id,
    this.labels,
    this.name,
    this.owner,
    String? status,
    this.systemData,
    this.type,
  }) : hypothesisStatus = hypothesisStatus ?? 'Unknown',
       status = status ?? 'New';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackTactics': ?attackTactics,
      'attackTechniques': ?attackTechniques,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'hypothesisStatus': ?hypothesisStatus,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'owner': ?owner?.toMap(),
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackTactics: pulumi.decodeOptional(
        map['attackTactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attackTechniques: pulumi.decodeOptional(
        map['attackTechniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hypothesisStatus: pulumi.decodeOptional(
        map['hypothesisStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeNullableObject(
        map['owner'],
        HuntOwnerResponse.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
