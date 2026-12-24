// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_router_nat_address_router_nat_address_args_doc}
/// The set of arguments for RouterNatAddress.
/// {@endtemplate}
/// {@macro pulumi_compute_router_nat_address_router_nat_address_args_doc}
class const RouterNatAddressArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A list of URLs of the IP resources to be drained. These IPs must be
  /// valid static external IPs that have been assigned to the NAT.
  final pulumi.Input<List<String>?>? drainNatIps,

  /// Self-links of NAT IPs to be used in a Nat service. Only valid if the referenced RouterNat
  /// natIpAllocateOption is set to MANUAL_ONLY.
  required final pulumi.Input<List<String>> natIps,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Region where the NAT service reside.
  final pulumi.Input<String?>? region,

  /// The name of the Cloud Router in which the referenced NAT service is configured.
  required final pulumi.Input<String> router,

  /// The name of the Nat service in which this address will be configured.
  required final pulumi.Input<String> routerNat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'drainNatIps': ?drainNatIps,
      'natIps': natIps,
      'project': ?project,
      'region': ?region,
      'router': router,
      'routerNat': routerNat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      drainNatIps: pulumi.decodeOptionalInput(
        map['drainNatIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      natIps: pulumi.decodeInput(
        map['natIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      router: pulumi.decodeInput(map['router'], pulumi.decodeString),
      routerNat: pulumi.decodeInput(map['routerNat'], pulumi.decodeString),
    );
  }
}
