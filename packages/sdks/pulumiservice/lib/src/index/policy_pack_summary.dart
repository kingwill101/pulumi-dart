// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Summary metadata for a policy pack available to an organization, including its Pulumi Registry provenance.
class const PolicyPackSummary({
  /// The display name of the policy pack.
  required final pulumi.Input<String> displayName,

  /// The name of the policy pack.
  required final pulumi.Input<String> name,

  /// The organization or user that published the policy pack. `pulumi` for Pulumi-published packs, otherwise the publishing organization's name. Omitted when the provider could not determine registry metadata for this pack.
  final pulumi.Input<String?>? publisher,

  /// Where the policy pack is hosted in the Pulumi Registry: `pulumi` for packs published by Pulumi (for example `cis-aws`), `private` for packs published by an organization. Omitted when the provider could not determine registry metadata for this pack.
  final pulumi.Input<String?>? source,

  /// List of version tags for this policy pack.
  required final pulumi.Input<List<String>> versionTags,

  /// List of version numbers for this policy pack.
  required final pulumi.Input<List<int>> versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'name': name,
      'publisher': ?publisher,
      'source': ?source,
      'versionTags': versionTags,
      'versions': versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      versionTags: pulumi.decodeInput(
        map['versionTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versions: pulumi.decodeInput(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
