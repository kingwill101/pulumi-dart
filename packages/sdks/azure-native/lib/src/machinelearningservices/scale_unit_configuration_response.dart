// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for ScaleUnit pool.
class ScaleUnitConfigurationResponse {
  /// Gets or sets a value indicating whether PublicEgress is disabled.
  final pulumi.Input<bool?>? disablePublicEgress;

  /// Gets or sets a list of Registry sources that will be used to confirm identity, storage, ACR.
  final pulumi.Input<List<String>?>? registries;

  /// Creates a new [ScaleUnitConfigurationResponse].
  /// [disablePublicEgress] Gets or sets a value indicating whether PublicEgress is disabled.
  /// [registries] Gets or sets a list of Registry sources that will be used to confirm identity, storage, ACR.
  new({pulumi.Input<bool?>? disablePublicEgress, this.registries})
    : disablePublicEgress =
          disablePublicEgress ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disablePublicEgress': ?disablePublicEgress,
      'registries': ?registries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disablePublicEgress: pulumi.decodeOptionalInput(
        map['disablePublicEgress'],
        pulumi.decodeBool,
      ),
      registries: pulumi.decodeOptionalInput(
        map['registries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
