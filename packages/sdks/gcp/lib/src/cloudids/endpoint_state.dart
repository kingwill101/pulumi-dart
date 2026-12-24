// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Endpoint resources.
class const EndpointState({
  /// Creation timestamp in RFC 3339 text format.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of the endpoint.
  final pulumi.Input<String?>? description,

  /// URL of the endpoint's network address to which traffic is to be sent by Packet Mirroring.
  final pulumi.Input<String?>? endpointForwardingRule,

  /// Internal IP address of the endpoint's network entry point.
  final pulumi.Input<String?>? endpointIp,

  /// The location for the endpoint.
  final pulumi.Input<String?>? location,

  /// Name of the endpoint in the format projects/{project_id}/locations/{locationId}/endpoints/{endpointId}.
  final pulumi.Input<String?>? name,

  /// Name of the VPC network that is connected to the IDS endpoint. This can either contain the VPC network name itself (like "src-net") or the full URL to the network (like "projects/{project_id}/global/networks/src-net").
  final pulumi.Input<String?>? network,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The minimum alert severity level that is reported by the endpoint.
  /// Possible values are: `INFORMATIONAL`, `LOW`, `MEDIUM`, `HIGH`, `CRITICAL`.
  final pulumi.Input<String?>? severity,

  /// Configuration for threat IDs excluded from generating alerts. Limit: 99 IDs.
  final pulumi.Input<List<String>?>? threatExceptions,

  /// Last update timestamp in RFC 3339 text format.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'endpointForwardingRule': ?endpointForwardingRule,
      'endpointIp': ?endpointIp,
      'location': ?location,
      'name': ?name,
      'network': ?network,
      'project': ?project,
      'severity': ?severity,
      'threatExceptions': ?threatExceptions,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      endpointForwardingRule: pulumi.decodeOptionalInput(
        map['endpointForwardingRule'],
        pulumi.decodeString,
      ),
      endpointIp: pulumi.decodeOptionalInput(
        map['endpointIp'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      threatExceptions: pulumi.decodeOptionalInput(
        map['threatExceptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
