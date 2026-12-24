// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLoadBalancerType.
class const GetLoadBalancerTypeResult({
  /// Date of the Load Balancer Type deprecation announcement.
  final String? deprecationAnnounced,

  /// Description of the Load Balancer Type.
  final String? description,

  /// ID of the Load Balancer Type.
  final int? id,

  /// Whether the Load Balancer Type is deprecated.
  final bool? isDeprecated,

  /// Maximum number of certificates that can be assigned for the Load Balancer of this type.
  final int? maxAssignedCertificates,

  /// Maximum number of simultaneous open connections for the Load Balancer of this type.
  final int? maxConnections,

  /// Maximum number of services for the Load Balancer of this type.
  final int? maxServices,

  /// Maximum number of targets for the Load Balancer of this type.
  final int? maxTargets,

  /// Name of the Load Balancer Type.
  final String? name,

  /// Date of the Load Balancer Type removal. After this date, the Load Balancer Type cannot be used anymore.
  final String? unavailableAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deprecationAnnounced': ?deprecationAnnounced,
      'description': ?description,
      'id': ?id,
      'isDeprecated': ?isDeprecated,
      'maxAssignedCertificates': ?maxAssignedCertificates,
      'maxConnections': ?maxConnections,
      'maxServices': ?maxServices,
      'maxTargets': ?maxTargets,
      'name': ?name,
      'unavailableAfter': ?unavailableAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deprecationAnnounced: pulumi.decodeOptional(
        map['deprecationAnnounced'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      isDeprecated: pulumi.decodeOptional(
        map['isDeprecated'],
        pulumi.decodeBool,
      ),
      maxAssignedCertificates: pulumi.decodeOptional(
        map['maxAssignedCertificates'],
        pulumi.decodeInt,
      ),
      maxConnections: pulumi.decodeOptional(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
      maxServices: pulumi.decodeOptional(map['maxServices'], pulumi.decodeInt),
      maxTargets: pulumi.decodeOptional(map['maxTargets'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      unavailableAfter: pulumi.decodeOptional(
        map['unavailableAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
