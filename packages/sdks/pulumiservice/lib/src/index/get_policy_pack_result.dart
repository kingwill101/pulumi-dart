// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPolicyPack.
class const GetPolicyPackResult({
  /// Configuration for the policy pack.
  final Map<String, dynamic>? config,

  /// The display name of the policy pack.
  final String? displayName,

  /// The name of the policy pack.
  final String? name,

  /// List of policies in this pack.
  final List<Map<String, dynamic>>? policies,

  /// The organization or user that published the policy pack. `pulumi` for Pulumi-published packs, otherwise the publishing organization's name. Omitted when the provider could not determine registry metadata for this pack.
  final String? publisher,

  /// Where the policy pack is hosted in the Pulumi Registry: `pulumi` for packs published by Pulumi (for example `cis-aws`), `private` for packs published by an organization. Omitted when the provider could not determine registry metadata for this pack.
  final String? source,

  /// The version number.
  final int? version,

  /// The version tag (if any).
  final String? versionTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config,
      'displayName': ?displayName,
      'name': ?name,
      'policies': ?policies,
      'publisher': ?publisher,
      'source': ?source,
      'version': ?version,
      'versionTag': ?versionTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptional(
        map['config'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, (value) => value),
        ),
      ),
      publisher: pulumi.decodeOptional(map['publisher'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
      versionTag: pulumi.decodeOptional(map['versionTag'], pulumi.decodeString),
    );
  }
}
