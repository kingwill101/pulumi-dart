// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_l2_isolation_domain_args_doc}
/// Arguments for getL2IsolationDomain.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_l2_isolation_domain_args_doc}
class const GetL2IsolationDomainArgs({
  /// Name of the L2 Isolation Domain.
  required final pulumi.Input<String> l2IsolationDomainName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'l2IsolationDomainName': l2IsolationDomainName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      l2IsolationDomainName: pulumi.decodeInput(
        map['l2IsolationDomainName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
