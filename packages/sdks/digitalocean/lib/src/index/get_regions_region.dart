// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionsRegion({
  /// A boolean value that represents whether new Droplets can be created in this region.
  required final pulumi.Input<bool> available,

  /// A set of features available in this region.
  required final pulumi.Input<List<String>> features,

  /// The display name of the region.
  required final pulumi.Input<String> name,

  /// A set of identifying slugs for the Droplet sizes available in this region.
  required final pulumi.Input<List<String>> sizes,

  /// A human-readable string that is used as a unique identifier for each region.
  required final pulumi.Input<String> slug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available,
      'features': features,
      'name': name,
      'sizes': sizes,
      'slug': slug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeBool),
      features: pulumi.decodeInput(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sizes: pulumi.decodeInput(
        map['sizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slug: pulumi.decodeInput(map['slug'], pulumi.decodeString),
    );
  }
}
