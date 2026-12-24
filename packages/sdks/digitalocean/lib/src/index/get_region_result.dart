// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegion.
class const GetRegionResult({
  /// A boolean value that represents whether new Droplets can be created in this region.
  final bool? available,

  /// A set of features available in this region.
  final List<String>? features,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The display name of the region.
  final String? name,

  /// A set of identifying slugs for the Droplet sizes available in this region.
  final List<String>? sizes,

  /// A human-readable string that is used as a unique identifier for each region.
  final String? slug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': ?available,
      'features': ?features,
      'id': ?id,
      'name': ?name,
      'sizes': ?sizes,
      'slug': ?slug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeOptional(map['available'], pulumi.decodeBool),
      features: pulumi.decodeOptional(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sizes: pulumi.decodeOptional(
        map['sizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slug: pulumi.decodeOptional(map['slug'], pulumi.decodeString),
    );
  }
}
