// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes properties of a network resource.
class const NetworkResourcePropertiesResponse({
  /// User readable description of the network.
  final pulumi.Input<String?>? description,

  /// The type of a Service Fabric container network.
  /// Expected value is 'NetworkResourceProperties'.
  required final pulumi.Input<String> kind,

  /// State of the resource.
  required final pulumi.Input<String> provisioningState,

  /// Status of the network.
  required final pulumi.Input<String> status,

  /// Gives additional information about the current status of the network.
  required final pulumi.Input<String> statusDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'kind': kind,
      'provisioningState': provisioningState,
      'status': status,
      'statusDetails': statusDetails,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusDetails: pulumi.decodeInput(
        map['statusDetails'],
        pulumi.decodeString,
      ),
    );
  }
}
