// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A region that this managed HSM Pool has been extended to.
class const MHSMGeoReplicatedRegion({
  /// A boolean value that indicates whether the region is the primary region or a secondary region.
  final pulumi.Input<bool?>? isPrimary,

  /// Name of the geo replicated region.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isPrimary': ?isPrimary, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isPrimary: pulumi.decodeOptionalInput(
        map['isPrimary'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
