// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationOauthConfigurationDynamicClientRegistration({
  /// Allows any client with redirect URIs on localhost.
  final pulumi.Input<bool?>? allowAnyOnLocalhost,

  /// Allows any client with redirect URIs on 127.0.0.1.
  final pulumi.Input<bool?>? allowAnyOnLoopback,

  /// The URIs that are allowed as redirect URIs for dynamically registered clients. Must use the `https` protocol. Paths may end in `/*` to match all sub-paths.
  final pulumi.Input<List<String>?>? allowedUris,

  /// Whether dynamic client registration is enabled.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAnyOnLocalhost': ?allowAnyOnLocalhost,
      'allowAnyOnLoopback': ?allowAnyOnLoopback,
      'allowedUris': ?allowedUris,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAnyOnLocalhost: pulumi.decodeOptionalInput(
        map['allowAnyOnLocalhost'],
        pulumi.decodeBool,
      ),
      allowAnyOnLoopback: pulumi.decodeOptionalInput(
        map['allowAnyOnLoopback'],
        pulumi.decodeBool,
      ),
      allowedUris: pulumi.decodeOptionalInput(
        map['allowedUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
