// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getSuppressionListAddress.
class const GetSuppressionListAddressResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The location where the SuppressionListAddress data is stored at rest. This value is inherited from the parent Domains resource.
  final String? dataLocation,

  /// Email address of the recipient.
  final String? email,

  /// The first name of the email recipient.
  final String? firstName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The date the address was last updated in a suppression list.
  final String? lastModified,

  /// The last name of the email recipient.
  final String? lastName,

  /// The name of the resource
  final String? name,

  /// An optional property to provide contextual notes or a description for an address.
  final String? notes,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataLocation': ?dataLocation,
      'email': ?email,
      'firstName': ?firstName,
      'id': ?id,
      'lastModified': ?lastModified,
      'lastName': ?lastName,
      'name': ?name,
      'notes': ?notes,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataLocation: pulumi.decodeOptional(
        map['dataLocation'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptional(map['firstName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptional(map['lastName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
