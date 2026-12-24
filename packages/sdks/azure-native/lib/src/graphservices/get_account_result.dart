// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_resource_response_properties.dart';
import 'account_resource_response_system_data.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure resource ID.
  final String? id,

  /// Location of the resource.
  final String? location,

  /// Azure resource name.
  final String? name,

  /// Property bag from billing account
  final AccountResourceResponseProperties? properties,

  /// Metadata pertaining to creation and last modification of the resource.
  final AccountResourceResponseSystemData? systemData,

  /// resource tags.
  final Map<String, String>? tags,

  /// Azure resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        AccountResourceResponseProperties.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        AccountResourceResponseSystemData.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
