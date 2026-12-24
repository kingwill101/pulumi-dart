// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWatcher.
class const GetWatcherResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets or sets the etag of the resource.
  final String? etag,

  /// Gets or sets the frequency at which the watcher is invoked.
  final double? executionFrequencyInSeconds,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Details of the user who last modified the watcher.
  final String? lastModifiedBy,

  /// Gets or sets the last modified time.
  final String? lastModifiedTime,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Gets or sets the name of the script the watcher is attached to, i.e. the name of an existing runbook.
  final String? scriptName,

  /// Gets or sets the parameters of the script.
  final Map<String, String>? scriptParameters,

  /// Gets or sets the name of the hybrid worker group the watcher will run on.
  final String? scriptRunOn,

  /// Gets the current status of the watcher.
  final String? status,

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
      'etag': ?etag,
      'executionFrequencyInSeconds': ?executionFrequencyInSeconds,
      'id': ?id,
      'lastModifiedBy': ?lastModifiedBy,
      'lastModifiedTime': ?lastModifiedTime,
      'location': ?location,
      'name': ?name,
      'scriptName': ?scriptName,
      'scriptParameters': ?scriptParameters,
      'scriptRunOn': ?scriptRunOn,
      'status': ?status,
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      executionFrequencyInSeconds: pulumi.decodeOptional(
        map['executionFrequencyInSeconds'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedBy: pulumi.decodeOptional(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scriptName: pulumi.decodeOptional(map['scriptName'], pulumi.decodeString),
      scriptParameters: pulumi.decodeOptional(
        map['scriptParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scriptRunOn: pulumi.decodeOptional(
        map['scriptRunOn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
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
