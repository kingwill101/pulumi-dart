// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the policy to be used for placement of a Service Fabric service where the instances or replicas of that service must be placed in a particular domain.
class const ServicePlacementRequiredDomainPolicyResponse({
  /// The name of the domain that should used for placement as per this policy.
  required final pulumi.Input<String> domainName,

  /// The type of placement policy for a service fabric service. Following are the possible values.
  /// Expected value is 'RequiredDomain'.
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
