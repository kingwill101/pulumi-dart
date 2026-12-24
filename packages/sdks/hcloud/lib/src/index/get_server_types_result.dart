// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_server_types_server_type.dart';

/// Result data returned by getServerTypes.
class const GetServerTypesResult({
  final List<String>? descriptions,

  /// The ID of this resource.
  final String? id,
  final List<String>? names,
  final List<String>? serverTypeIds,
  final List<GetServerTypesServerType>? serverTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'descriptions': ?descriptions,
      'id': ?id,
      'names': ?names,
      'serverTypeIds': ?serverTypeIds,
      'serverTypes': ?switch (serverTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServerTypesServerType,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      descriptions: pulumi.decodeOptional(
        map['descriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverTypeIds: pulumi.decodeOptional(
        map['serverTypeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverTypes: pulumi.decodeOptional(
        map['serverTypes'],
        (value) =>
            pulumi.decodeObjectList(value, GetServerTypesServerType.fromMap),
      ),
    );
  }
}
