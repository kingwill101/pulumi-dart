// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Common input details for network mapping operation.
class const CreateNetworkMappingInputProperties({
  /// Fabric specific input properties.
  final pulumi.Input<dynamic>? fabricSpecificDetails,

  /// Recovery fabric Name.
  final pulumi.Input<String?>? recoveryFabricName,

  /// Recovery network Id.
  required final pulumi.Input<String> recoveryNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricSpecificDetails': ?fabricSpecificDetails,
      'recoveryFabricName': ?recoveryFabricName,
      'recoveryNetworkId': recoveryNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricSpecificDetails: pulumi.decodeOptionalInput(
        map['fabricSpecificDetails'],
        (value) => value,
      ),
      recoveryFabricName: pulumi.decodeOptionalInput(
        map['recoveryFabricName'],
        pulumi.decodeString,
      ),
      recoveryNetworkId: pulumi.decodeInput(
        map['recoveryNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
