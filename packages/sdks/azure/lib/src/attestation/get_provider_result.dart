// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProvider.
class const GetProviderResult({
  /// The (Endpoint|URI) of the Attestation Service.
  final String? attestationUri,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Attestation Provider exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Attestation Provider.
  final Map<String, String>? tags,

  /// Trust model used for the Attestation Service.
  final String? trustModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationUri': ?attestationUri,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'trustModel': ?trustModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationUri: pulumi.decodeOptional(
        map['attestationUri'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustModel: pulumi.decodeOptional(map['trustModel'], pulumi.decodeString),
    );
  }
}
