// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPeeredDnsDomain.
class const GetPeeredDnsDomainResult({
  final String? deletionPolicy,
  final String? dnsSuffix,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? network,
  final String? parent,
  final String? project,
  final String? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'dnsSuffix': ?dnsSuffix,
      'id': ?id,
      'name': ?name,
      'network': ?network,
      'parent': ?parent,
      'project': ?project,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      dnsSuffix: pulumi.decodeOptional(map['dnsSuffix'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
    );
  }
}
