// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_guest_attributes_query_value.dart';

/// Result data returned by getInstanceGuestAttributes.
class const GetInstanceGuestAttributesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? project,
  final String? queryPath,

  /// Structure is documented below.
  final List<GetInstanceGuestAttributesQueryValue>? queryValues,
  final String? region,
  final String? variableKey,

  /// Value of the queried guest_attribute.
  final String? variableValue,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'project': ?project,
      'queryPath': ?queryPath,
      'queryValues': ?switch (queryValues) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceGuestAttributesQueryValue,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'variableKey': ?variableKey,
      'variableValue': ?variableValue,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      queryPath: pulumi.decodeOptional(map['queryPath'], pulumi.decodeString),
      queryValues: pulumi.decodeOptional(
        map['queryValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceGuestAttributesQueryValue.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      variableKey: pulumi.decodeOptional(
        map['variableKey'],
        pulumi.decodeString,
      ),
      variableValue: pulumi.decodeOptional(
        map['variableValue'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
