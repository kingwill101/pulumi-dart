// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The URI of the Trusted Signing Account.
  final String? accountUri,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Trusted Signing Account exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The sku name of the Trusted Signing Account.
  final String? skuName,

  /// A mapping of tags assigned to the Trusted Signing Account.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountUri': ?accountUri,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountUri: pulumi.decodeOptional(map['accountUri'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
