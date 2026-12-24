// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listVendorSkusCredential.
class const ListVendorSkusCredentialResult({
  /// The Acr server url
  final String? acrServerUrl,

  /// The credential value.
  final String? acrToken,

  /// The UTC time when credential will expire.
  final String? expiry,

  /// The repositories that could be accessed using the current credential.
  final List<String>? repositories,

  /// The username of the sku credential.
  final String? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrServerUrl': ?acrServerUrl,
      'acrToken': ?acrToken,
      'expiry': ?expiry,
      'repositories': ?repositories,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrServerUrl: pulumi.decodeOptional(
        map['acrServerUrl'],
        pulumi.decodeString,
      ),
      acrToken: pulumi.decodeOptional(map['acrToken'], pulumi.decodeString),
      expiry: pulumi.decodeOptional(map['expiry'], pulumi.decodeString),
      repositories: pulumi.decodeOptional(
        map['repositories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
    );
  }
}
