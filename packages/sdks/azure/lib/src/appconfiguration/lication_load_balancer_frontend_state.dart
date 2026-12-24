// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LicationLoadBalancerFrontend resources.
class const LicationLoadBalancerFrontendState({
  /// The ID of the Application Gateway for Containers. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationLoadBalancerId,

  /// The Fully Qualified Domain Name of the DNS record associated to an Application Gateway for Containers Frontend.
  final pulumi.Input<String?>? fullyQualifiedDomainName,

  /// The name which should be used for this Application Gateway for Containers Frontend. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the Application Gateway for Containers Frontend.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLoadBalancerId': ?applicationLoadBalancerId,
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLoadBalancerId: pulumi.decodeOptionalInput(
        map['applicationLoadBalancerId'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptionalInput(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
