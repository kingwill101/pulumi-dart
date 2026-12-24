// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getImage.
class const GetImageResult({
  /// CPU architecture compatible with the Image.
  final String? architecture,

  /// Point in time when the Image was created (in RFC3339 format).
  final String? created,

  /// Point in time when the Image was marked as deprecated (in RFC3339 format).
  final String? deprecated,

  /// Date of the Image deprecation announcement.
  final String? deprecationAnnounced,

  /// Description of the Image.
  final String? description,

  /// ID of the Image.
  final int? id,

  /// Include deprecated images.
  final bool? includeDeprecated,

  /// Whether the Image is deprecated.
  final bool? isDeprecated,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final Map<String, String>? labels,

  /// Sort results by created date, and return the most recent result.
  final bool? mostRecent,

  /// Name of the Image, only present when the type is `system`.
  final String? name,

  /// Flavor of the operating system contained in the Image.
  final String? osFlavor,

  /// Version of the operating system contained in the Image.
  final String? osVersion,

  /// Whether the Image is optimized for a rapid deployment.
  final bool? rapidDeploy,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final String? selector,

  /// Type of the Image, for example `system`, `backup` or `snapshot`.
  final String? type,

  /// Date of the Image removal. After this date, the Image cannot be used anymore.
  final String? unavailableAfter,

  /// Filter results by architecture, for example `x86` (default) or `arm`.
  final String? withArchitecture,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final String? withSelector,

  /// Filter results by statuses, for example `creating` or `available`.
  final List<String>? withStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': ?architecture,
      'created': ?created,
      'deprecated': ?deprecated,
      'deprecationAnnounced': ?deprecationAnnounced,
      'description': ?description,
      'id': ?id,
      'includeDeprecated': ?includeDeprecated,
      'isDeprecated': ?isDeprecated,
      'labels': ?labels,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'osFlavor': ?osFlavor,
      'osVersion': ?osVersion,
      'rapidDeploy': ?rapidDeploy,
      'selector': ?selector,
      'type': ?type,
      'unavailableAfter': ?unavailableAfter,
      'withArchitecture': ?withArchitecture,
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptional(
        map['architecture'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      deprecated: pulumi.decodeOptional(map['deprecated'], pulumi.decodeString),
      deprecationAnnounced: pulumi.decodeOptional(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      includeDeprecated: pulumi.decodeOptional(
        map['includeDeprecated'],
        pulumi.decodeBool,
      ),
      isDeprecated: pulumi.decodeOptional(
        map['isDeprecated'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osFlavor: pulumi.decodeOptional(map['osFlavor'], pulumi.decodeString),
      osVersion: pulumi.decodeOptional(map['osVersion'], pulumi.decodeString),
      rapidDeploy: pulumi.decodeOptional(map['rapidDeploy'], pulumi.decodeBool),
      selector: pulumi.decodeOptional(map['selector'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unavailableAfter: pulumi.decodeOptional(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
      withArchitecture: pulumi.decodeOptional(
        map['withArchitecture'],
        pulumi.decodeString,
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
      withStatuses: pulumi.decodeOptional(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
