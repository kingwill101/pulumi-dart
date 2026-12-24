// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listEndpointManagedProxyDetails.
class const ListEndpointManagedProxyDetailsResult({
  /// The expiration time of short lived proxy name in unix epoch.
  final double? expiresOn,

  /// The short lived proxy name.
  final String? proxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expiresOn': ?expiresOn, 'proxy': ?proxy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeNumber),
      proxy: pulumi.decodeOptional(map['proxy'], pulumi.decodeString),
    );
  }
}
