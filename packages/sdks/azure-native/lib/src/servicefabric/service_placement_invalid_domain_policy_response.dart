// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the policy to be used for placement of a Service Fabric service where a particular fault or upgrade domain should not be used for placement of the instances or replicas of that service.
class const ServicePlacementInvalidDomainPolicyResponse({
  /// The name of the domain that should not be used for placement.
  required final pulumi.Input<String> domainName,

  /// The type of placement policy for a service fabric service. Following are the possible values.
  /// Expected value is 'InvalidDomain'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domainName': domainName, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
