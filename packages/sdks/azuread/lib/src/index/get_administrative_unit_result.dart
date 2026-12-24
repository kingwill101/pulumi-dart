// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAdministrativeUnit.
class const GetAdministrativeUnitResult({
  /// The description of the administrative unit.
  final String? description,

  /// The display name of the administrative unit.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of object IDs of members who are present in this administrative unit.
  final List<String>? members,

  /// The object ID of the administrative unit.
  final String? objectId,

  /// Whether the administrative unit _and_ its members are hidden or publicly viewable in the directory. One of: `Hiddenmembership` or `Public`.
  final String? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'members': ?members,
      'objectId': ?objectId,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      members: pulumi.decodeOptional(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      visibility: pulumi.decodeOptional(map['visibility'], pulumi.decodeString),
    );
  }
}
