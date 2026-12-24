// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistrationDnsSettingsCustomDnsDsRecord({
  /// The algorithm used to generate the referenced DNSKEY.
  final pulumi.Input<String?>? algorithm,

  /// The digest generated from the referenced DNSKEY.
  final pulumi.Input<String?>? digest,

  /// The hash function used to generate the digest of the referenced DNSKEY.
  final pulumi.Input<String?>? digestType,

  /// The key tag of the record. Must be set in range 0 -- 65535.
  final pulumi.Input<int?>? keyTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'digest': ?digest,
      'digestType': ?digestType,
      'keyTag': ?keyTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptionalInput(
        map['algorithm'],
        pulumi.decodeString,
      ),
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      digestType: pulumi.decodeOptionalInput(
        map['digestType'],
        pulumi.decodeString,
      ),
      keyTag: pulumi.decodeOptionalInput(map['keyTag'], pulumi.decodeInt),
    );
  }
}
