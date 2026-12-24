// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_goldengate_connection_types_goldengate_connection_type.dart';

/// Result data returned by getGoldengateConnectionTypes.
class const GetGoldengateConnectionTypesResult({
  final List<GetGoldengateConnectionTypesGoldengateConnectionType>?
  goldengateConnectionTypes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goldengateConnectionTypes': ?switch (goldengateConnectionTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGoldengateConnectionTypesGoldengateConnectionType,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goldengateConnectionTypes: pulumi.decodeOptional(
        map['goldengateConnectionTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGoldengateConnectionTypesGoldengateConnectionType.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
