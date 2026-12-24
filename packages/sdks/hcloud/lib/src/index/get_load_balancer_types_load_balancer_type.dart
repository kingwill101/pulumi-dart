// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerTypesLoadBalancerType({
  /// Date of the Load Balancer Type deprecation announcement.
  required final pulumi.Input<String> deprecationAnnounced,

  /// Description of the Load Balancer Type.
  required final pulumi.Input<String> description,

  /// ID of the Load Balancer Type.
  required final pulumi.Input<int> id,

  /// Whether the Load Balancer Type is deprecated.
  required final pulumi.Input<bool> isDeprecated,

  /// Maximum number of certificates that can be assigned for the Load Balancer of this type.
  required final pulumi.Input<int> maxAssignedCertificates,

  /// Maximum number of simultaneous open connections for the Load Balancer of this type.
  required final pulumi.Input<int> maxConnections,

  /// Maximum number of services for the Load Balancer of this type.
  required final pulumi.Input<int> maxServices,

  /// Maximum number of targets for the Load Balancer of this type.
  required final pulumi.Input<int> maxTargets,

  /// Name of the Load Balancer Type.
  required final pulumi.Input<String> name,

  /// Date of the Load Balancer Type removal. After this date, the Load Balancer Type cannot be used anymore.
  required final pulumi.Input<String> unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deprecationAnnounced': deprecationAnnounced,
      'description': description,
      'id': id,
      'isDeprecated': isDeprecated,
      'maxAssignedCertificates': maxAssignedCertificates,
      'maxConnections': maxConnections,
      'maxServices': maxServices,
      'maxTargets': maxTargets,
      'name': name,
      'unavailableAfter': unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deprecationAnnounced: pulumi.decodeInput(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeInput(map['isDeprecated'], pulumi.decodeBool),
      maxAssignedCertificates: pulumi.decodeInput(
        map['maxAssignedCertificates'],
        pulumi.decodeInt,
      ),
      maxConnections: pulumi.decodeInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
      maxServices: pulumi.decodeInput(map['maxServices'], pulumi.decodeInt),
      maxTargets: pulumi.decodeInput(map['maxTargets'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      unavailableAfter: pulumi.decodeInput(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
