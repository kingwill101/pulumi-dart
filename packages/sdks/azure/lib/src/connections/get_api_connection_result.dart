// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiConnection.
class const GetApiConnectionResult({
  /// The display name of the API Connection.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the API Connection exists.
  final String? location,

  /// The ID of the Managed API that this connection is linked to.
  final String? managedApiId,
  final String? name,

  /// A mapping of parameter names to their values for the API Connection.
  final Map<String, String>? parameterValues,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the API Connection.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'location': ?location,
      'managedApiId': ?managedApiId,
      'name': ?name,
      'parameterValues': ?parameterValues,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedApiId: pulumi.decodeOptional(
        map['managedApiId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameterValues: pulumi.decodeOptional(
        map['parameterValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
