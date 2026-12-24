// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountNetworkRulesPrivateLinkAccess({
  /// The ID of the Azure resource that should be allowed access to the target storage account.
  required final pulumi.Input<String> endpointResourceId,

  /// The tenant id of the resource of the resource access rule to be granted access. Defaults to the current tenant id.
  final pulumi.Input<String?>? endpointTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointResourceId': endpointResourceId,
      'endpointTenantId': ?endpointTenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointResourceId: pulumi.decodeInput(
        map['endpointResourceId'],
        pulumi.decodeString,
      ),
      endpointTenantId: pulumi.decodeOptionalInput(
        map['endpointTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
