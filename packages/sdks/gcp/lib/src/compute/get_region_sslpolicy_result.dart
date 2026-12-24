// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegionSSLPolicy.
class const GetRegionSSLPolicyResult({
  final String? creationTimestamp,

  /// If the `profile` is `CUSTOM`, these are the custom encryption
  /// ciphers supported by the profile. If the `profile` is *not* `CUSTOM`, this
  /// attribute will be empty.
  final List<String>? customFeatures,
  final String? deletionPolicy,

  /// Description of this SSL Policy.
  final String? description,

  /// The set of enabled encryption ciphers as a result of the policy config
  final List<String>? enabledFeatures,

  /// Fingerprint of this resource.
  final String? fingerprint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The minimum supported TLS version of this policy.
  final String? minTlsVersion,
  final String? name,

  /// The post-quantum key exchange setting of this policy.
  final String? postQuantumKeyExchange,

  /// The Google-curated or custom profile used by this policy.
  final String? profile,
  final String? project,
  final String? region,

  /// The URI of the created resource.
  final String? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'customFeatures': ?customFeatures,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'enabledFeatures': ?enabledFeatures,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'minTlsVersion': ?minTlsVersion,
      'name': ?name,
      'postQuantumKeyExchange': ?postQuantumKeyExchange,
      'profile': ?profile,
      'project': ?project,
      'region': ?region,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      customFeatures: pulumi.decodeOptional(
        map['customFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabledFeatures: pulumi.decodeOptional(
        map['enabledFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      minTlsVersion: pulumi.decodeOptional(
        map['minTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      postQuantumKeyExchange: pulumi.decodeOptional(
        map['postQuantumKeyExchange'],
        pulumi.decodeString,
      ),
      profile: pulumi.decodeOptional(map['profile'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
