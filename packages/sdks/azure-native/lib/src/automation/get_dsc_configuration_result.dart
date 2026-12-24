// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_source_response.dart';
import 'dsc_configuration_parameter_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDscConfiguration.
class const GetDscConfigurationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets or sets the etag of the resource.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets the job count of the configuration.
  final int? jobCount,

  /// Gets or sets the last modified time.
  final String? lastModifiedTime,

  /// The geo-location where the resource lives
  final String? location,

  /// Gets or sets verbose log option.
  final bool? logVerbose,

  /// The name of the resource
  final String? name,

  /// Gets the number of compiled node configurations.
  final int? nodeConfigurationCount,

  /// Gets or sets the configuration parameters.
  final Map<String, DscConfigurationParameterResponse>? parameters,

  /// Gets or sets the provisioning state of the configuration.
  final String? provisioningState,

  /// Gets or sets the source.
  final ContentSourceResponse? source,

  /// Gets or sets the state of the configuration.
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
      'etag': ?etag,
      'id': ?id,
      'jobCount': ?jobCount,
      'lastModifiedTime': ?lastModifiedTime,
      'location': ?location,
      'logVerbose': ?logVerbose,
      'name': ?name,
      'nodeConfigurationCount': ?nodeConfigurationCount,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            DscConfigurationParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'source': ?source?.toMap(),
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jobCount: pulumi.decodeOptional(map['jobCount'], pulumi.decodeInt),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logVerbose: pulumi.decodeOptional(map['logVerbose'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeConfigurationCount: pulumi.decodeOptional(
        map['nodeConfigurationCount'],
        pulumi.decodeInt,
      ),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          DscConfigurationParameterResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeNullableObject(
        map['source'],
        ContentSourceResponse.fromMap,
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
