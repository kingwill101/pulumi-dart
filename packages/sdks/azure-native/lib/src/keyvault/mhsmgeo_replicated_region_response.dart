// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A region that this managed HSM Pool has been extended to.
class const MHSMGeoReplicatedRegionResponse({
  /// A boolean value that indicates whether the region is the primary region or a secondary region.
  final pulumi.Input<bool?>? isPrimary,

  /// Name of the geo replicated region.
  final pulumi.Input<String?>? name,

  /// Provisioning state of the geo replicated region.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isPrimary': ?isPrimary,
      'name': ?name,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isPrimary: pulumi.decodeOptionalInput(
        map['isPrimary'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
