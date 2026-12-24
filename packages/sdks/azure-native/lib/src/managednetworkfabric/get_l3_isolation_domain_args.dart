// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_l3_isolation_domain_args_doc}
/// Arguments for getL3IsolationDomain.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_l3_isolation_domain_args_doc}
class const GetL3IsolationDomainArgs({
  /// Name of the L3 Isolation Domain.
  required final pulumi.Input<String> l3IsolationDomainName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'l3IsolationDomainName': l3IsolationDomainName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      l3IsolationDomainName: pulumi.decodeInput(
        map['l3IsolationDomainName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
