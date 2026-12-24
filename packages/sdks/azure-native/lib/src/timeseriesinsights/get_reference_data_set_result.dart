// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_data_set_key_property_response.dart';

/// Result data returned by getReferenceDataSet.
class const GetReferenceDataSetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The time the resource was created.
  final String? creationTime,

  /// The reference data set key comparison behavior can be set using this property. By default, the value is 'Ordinal' - which means case sensitive key comparison will be performed while joining reference data with events or while adding new reference data. When 'OrdinalIgnoreCase' is set, case insensitive comparison will be used.
  final String? dataStringComparisonBehavior,

  /// Resource Id
  final String? id,

  /// The list of key properties for the reference data set.
  final List<ReferenceDataSetKeyPropertyResponse>? keyProperties,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'dataStringComparisonBehavior': ?dataStringComparisonBehavior,
      'id': ?id,
      'keyProperties': ?switch (keyProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ReferenceDataSetKeyPropertyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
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
      dataStringComparisonBehavior: pulumi.decodeOptional(
        map['dataStringComparisonBehavior'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyProperties: pulumi.decodeOptional(
        map['keyProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          ReferenceDataSetKeyPropertyResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
