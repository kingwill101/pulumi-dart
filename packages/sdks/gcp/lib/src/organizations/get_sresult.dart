// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sorganization.dart';

/// Result data returned by getS.
class const GetSResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of all retrieved organizations. Structure is defined below.
  final List<GetSOrganization>? organizations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'organizations': ?switch (organizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSOrganization, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      organizations: pulumi.decodeOptional(
        map['organizations'],
        (value) => pulumi.decodeObjectList(value, GetSOrganization.fromMap),
      ),
    );
  }
}
