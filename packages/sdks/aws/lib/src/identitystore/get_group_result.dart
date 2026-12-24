// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_alternate_identifier.dart';
import 'get_group_external_id.dart';

/// Result data returned by getGroup.
class const GetGroupResult({
  final GetGroupAlternateIdentifier? alternateIdentifier,

  /// Description of the specified group.
  final String? description,

  /// Group's display name value.
  final String? displayName,

  /// List of identifiers issued to this resource by an external identity provider.
  final List<GetGroupExternalId>? externalIds,
  final String? groupId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? identityStoreId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternateIdentifier': ?alternateIdentifier?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'externalIds': ?switch (externalIds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupExternalId, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'groupId': ?groupId,
      'id': ?id,
      'identityStoreId': ?identityStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternateIdentifier: pulumi.decodeNullableObject(
        map['alternateIdentifier'],
        GetGroupAlternateIdentifier.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      externalIds: pulumi.decodeOptional(
        map['externalIds'],
        (value) => pulumi.decodeObjectList(value, GetGroupExternalId.fromMap),
      ),
      groupId: pulumi.decodeOptional(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityStoreId: pulumi.decodeOptional(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
