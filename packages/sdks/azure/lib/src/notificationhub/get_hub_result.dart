// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hub_apns_credential.dart';
import 'get_hub_gcm_credential.dart';

/// Result data returned by getHub.
class const GetHubResult({
  /// A `apnsCredential` block as defined below.
  final List<GetHubApnsCredential>? apnsCredentials,

  /// A `gcmCredential` block as defined below.
  final List<GetHubGcmCredential>? gcmCredentials,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region in which this Notification Hub exists.
  final String? location,
  final String? name,
  final String? namespaceName,
  final String? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apnsCredentials': ?switch (apnsCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetHubApnsCredential, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'gcmCredentials': ?switch (gcmCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetHubGcmCredential, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'namespaceName': ?namespaceName,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apnsCredentials: pulumi.decodeOptional(
        map['apnsCredentials'],
        (value) => pulumi.decodeObjectList(value, GetHubApnsCredential.fromMap),
      ),
      gcmCredentials: pulumi.decodeOptional(
        map['gcmCredentials'],
        (value) => pulumi.decodeObjectList(value, GetHubGcmCredential.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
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
