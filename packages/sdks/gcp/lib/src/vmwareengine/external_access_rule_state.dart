// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'external_access_rule_destination_ip_range.dart';
import 'external_access_rule_source_ip_range.dart';

/// Input properties used for looking up and filtering ExternalAccessRule resources.
class const ExternalAccessRuleState({
  /// The action that the external access rule performs.
  /// Possible values are: `ALLOW`, `DENY`.
  final pulumi.Input<String?>? action,

  /// Creation time of this resource.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and
  /// up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided description for the external access rule.
  final pulumi.Input<String?>? description,

  /// If destination ranges are specified, the external access rule applies only to
  /// traffic that has a destination IP address in these ranges.
  /// Structure is documented below.
  final pulumi.Input<List<ExternalAccessRuleDestinationIpRange>?>?
  destinationIpRanges,

  /// A list of destination ports to which the external access rule applies.
  final pulumi.Input<List<String>?>? destinationPorts,

  /// The IP protocol to which the external access rule applies.
  final pulumi.Input<String?>? ipProtocol,

  /// The ID of the external access rule.
  final pulumi.Input<String?>? name,

  /// The resource name of the network policy.
  /// Resource names are schemeless URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names.
  /// For example: projects/my-project/locations/us-west1-a/networkPolicies/my-policy
  final pulumi.Input<String?>? parent,

  /// External access rule priority, which determines the external access rule to use when multiple rules apply.
  final pulumi.Input<int?>? priority,

  /// If source ranges are specified, the external access rule applies only to
  /// traffic that has a source IP address in these ranges.
  /// Structure is documented below.
  final pulumi.Input<List<ExternalAccessRuleSourceIpRange>?>? sourceIpRanges,

  /// A list of source ports to which the external access rule applies.
  final pulumi.Input<List<String>?>? sourcePorts,

  /// State of the Cluster.
  final pulumi.Input<String?>? state,

  /// System-generated unique identifier for the resource.
  final pulumi.Input<String?>? uid,

  /// Last updated time of this resource.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine
  /// fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'destinationIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExternalAccessRuleDestinationIpRange>,
            List<Map<String, dynamic>>
          >(
            destinationIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  ExternalAccessRuleDestinationIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationPorts': ?destinationPorts,
      'ipProtocol': ?ipProtocol,
      'name': ?name,
      'parent': ?parent,
      'priority': ?priority,
      'sourceIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExternalAccessRuleSourceIpRange>,
            List<Map<String, dynamic>>
          >(
            sourceIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  ExternalAccessRuleSourceIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourcePorts': ?sourcePorts,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      destinationIpRanges: pulumi.decodeOptionalInput(
        map['destinationIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          ExternalAccessRuleDestinationIpRange.fromMap,
        ),
      ),
      destinationPorts: pulumi.decodeOptionalInput(
        map['destinationPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipProtocol: pulumi.decodeOptionalInput(
        map['ipProtocol'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      sourceIpRanges: pulumi.decodeOptionalInput(
        map['sourceIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          ExternalAccessRuleSourceIpRange.fromMap,
        ),
      ),
      sourcePorts: pulumi.decodeOptionalInput(
        map['sourcePorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
