// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a HorizonDB replica.
class const HorizonDbReplicaPropertiesResponse({
  /// The availability zone of the replica.
  final pulumi.Input<String?>? availabilityZone,

  /// The fully qualified domain name of the replica.
  required final pulumi.Input<String> fullyQualifiedDomainName,

  /// The provisioning state of the replica.
  required final pulumi.Input<String> provisioningState,

  /// Role of the replica.
  final pulumi.Input<String?>? role,

  /// Current status of the replica.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'fullyQualifiedDomainName': fullyQualifiedDomainName,
      'provisioningState': provisioningState,
      'role': ?role,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeInput(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
