// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Neighbor Address properties.
class const NeighborAddressResponse({
  /// IP Address.
  final pulumi.Input<String?>? address,

  /// Configuration state of the resource.
  required final pulumi.Input<String> configurationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'configurationState': configurationState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      configurationState: pulumi.decodeInput(
        map['configurationState'],
        pulumi.decodeString,
      ),
    );
  }
}
