// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_location_authentication.dart';

/// Result data returned by getCustomLocation.
class const GetCustomLocationResult({
  /// An `authentication` block as defined below.
  final List<GetCustomLocationAuthentication>? authentications,

  /// The list of Cluster Extension IDs.
  final List<String>? clusterExtensionIds,

  /// The display name of the Custom Location.
  final String? displayName,

  /// The host resource ID.
  final String? hostResourceId,

  /// The host type of the Custom Location.
  final String? hostType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure location where the Custom Location exists.
  final String? location,
  final String? name,

  /// The namespace of the Custom Location.
  final String? namespace,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentications': ?switch (authentications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomLocationAuthentication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'clusterExtensionIds': ?clusterExtensionIds,
      'displayName': ?displayName,
      'hostResourceId': ?hostResourceId,
      'hostType': ?hostType,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'namespace': ?namespace,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentications: pulumi.decodeOptional(
        map['authentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomLocationAuthentication.fromMap,
        ),
      ),
      clusterExtensionIds: pulumi.decodeOptional(
        map['clusterExtensionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      hostResourceId: pulumi.decodeOptional(
        map['hostResourceId'],
        pulumi.decodeString,
      ),
      hostType: pulumi.decodeOptional(map['hostType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptional(map['namespace'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
