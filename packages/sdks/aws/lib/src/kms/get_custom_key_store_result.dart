// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCustomKeyStore.
class const GetCustomKeyStoreResult({
  /// ID for the CloudHSM cluster that is associated with the custom key store.
  final String? cloudHsmClusterId,

  /// Whether the custom key store is connected to its CloudHSM cluster.
  final String? connectionState,

  /// Date and time when the custom key store was created.
  final String? creationDate,
  final String? customKeyStoreId,
  final String? customKeyStoreName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Trust anchor certificate of the associated CloudHSM cluster.
  final String? trustAnchorCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudHsmClusterId': ?cloudHsmClusterId,
      'connectionState': ?connectionState,
      'creationDate': ?creationDate,
      'customKeyStoreId': ?customKeyStoreId,
      'customKeyStoreName': ?customKeyStoreName,
      'id': ?id,
      'region': ?region,
      'trustAnchorCertificate': ?trustAnchorCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudHsmClusterId: pulumi.decodeOptional(
        map['cloudHsmClusterId'],
        pulumi.decodeString,
      ),
      connectionState: pulumi.decodeOptional(
        map['connectionState'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      customKeyStoreId: pulumi.decodeOptional(
        map['customKeyStoreId'],
        pulumi.decodeString,
      ),
      customKeyStoreName: pulumi.decodeOptional(
        map['customKeyStoreName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      trustAnchorCertificate: pulumi.decodeOptional(
        map['trustAnchorCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
