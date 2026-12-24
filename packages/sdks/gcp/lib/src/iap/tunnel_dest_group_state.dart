// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TunnelDestGroup resources.
class const TunnelDestGroupState({
  /// List of CIDRs that this group applies to.
  final pulumi.Input<List<String>?>? cidrs,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// List of FQDNs that this group applies to.
  final pulumi.Input<List<String>?>? fqdns,

  /// Unique tunnel destination group name.
  final pulumi.Input<String?>? groupName,

  /// Full resource name.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of the tunnel group. Must be the same as the network resources in the group.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrs': ?cidrs,
      'deletionPolicy': ?deletionPolicy,
      'fqdns': ?fqdns,
      'groupName': ?groupName,
      'name': ?name,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrs: pulumi.decodeOptionalInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
