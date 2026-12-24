// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_network_policy_association.dart';

/// Input properties used for looking up and filtering RegionNetworkPolicy resources.
class const RegionNetworkPolicyState({
  /// [Output Only] A list of associations that belong to this network policy.
  /// Structure is documented below.
  final pulumi.Input<List<RegionNetworkPolicyAssociation>?>? associations,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// User-provided name of the Network policy. The name should be unique in the project in which the policy is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression a-z? which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of this resource.
  final pulumi.Input<String?>? region,

  /// The unique identifier for the resource. This identifier is defined by the server.
  final pulumi.Input<String?>? regionNetworkPolicyId,

  /// Total count of all firewall policy rule tuples. A firewall policy can not exceed a set number of tuples.
  final pulumi.Input<int?>? ruleTupleCount,

  /// Server-defined URL for the resource.
  final pulumi.Input<String?>? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final pulumi.Input<String?>? selfLinkWithId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associations':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionNetworkPolicyAssociation>,
            List<Map<String, dynamic>>
          >(
            associations,
            (value) =>
                pulumi.Input.encodeList<
                  RegionNetworkPolicyAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'name': ?name,
      'project': ?project,
      'region': ?region,
      'regionNetworkPolicyId': ?regionNetworkPolicyId,
      'ruleTupleCount': ?ruleTupleCount,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associations: pulumi.decodeOptionalInput(
        map['associations'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionNetworkPolicyAssociation.fromMap,
        ),
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionNetworkPolicyId: pulumi.decodeOptionalInput(
        map['regionNetworkPolicyId'],
        pulumi.decodeString,
      ),
      ruleTupleCount: pulumi.decodeOptionalInput(
        map['ruleTupleCount'],
        pulumi.decodeInt,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      selfLinkWithId: pulumi.decodeOptionalInput(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
    );
  }
}
