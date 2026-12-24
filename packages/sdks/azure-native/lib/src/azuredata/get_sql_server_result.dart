// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSqlServer.
class const GetSqlServerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Cores of the Sql Server.
  final int? cores,

  /// Sql Server Edition.
  final String? edition,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Sql Server Json Property Bag.
  final String? propertyBag,

  /// ID for Parent Sql Server Registration.
  final String? registrationID,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,

  /// Version of the Sql Server.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cores': ?cores,
      'edition': ?edition,
      'id': ?id,
      'name': ?name,
      'propertyBag': ?propertyBag,
      'registrationID': ?registrationID,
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
      cores: pulumi.decodeOptional(map['cores'], pulumi.decodeInt),
      edition: pulumi.decodeOptional(map['edition'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      propertyBag: pulumi.decodeOptional(
        map['propertyBag'],
        pulumi.decodeString,
      ),
      registrationID: pulumi.decodeOptional(
        map['registrationID'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
