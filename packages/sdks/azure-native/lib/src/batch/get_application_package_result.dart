// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getApplicationPackage.
class const GetApplicationPackageResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The ETag of the resource, used for concurrency statements.
  final String? etag,

  /// The format of the application package, if the package is active.
  final String? format,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The time at which the package was last activated, if the package is active.
  final String? lastActivationTime,

  /// The name of the resource
  final String? name,

  /// The current state of the application package.
  final String? state,

  /// The URL for the application package in Azure Storage.
  final String? storageUrl,

  /// The UTC time at which the Azure Storage URL will expire.
  final String? storageUrlExpiry,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tags of the resource.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'format': ?format,
      'id': ?id,
      'lastActivationTime': ?lastActivationTime,
      'name': ?name,
      'state': ?state,
      'storageUrl': ?storageUrl,
      'storageUrlExpiry': ?storageUrlExpiry,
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastActivationTime: pulumi.decodeOptional(
        map['lastActivationTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      storageUrl: pulumi.decodeOptional(map['storageUrl'], pulumi.decodeString),
      storageUrlExpiry: pulumi.decodeOptional(
        map['storageUrlExpiry'],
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
    );
  }
}
