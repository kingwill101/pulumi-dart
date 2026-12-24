// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_v1_management_dns_zone_binding_args_doc}
/// The set of arguments for ManagementDnsZoneBinding.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_management_dns_zone_binding_args_doc}
class const ManagementDnsZoneBindingArgs({
  /// User-provided description for this resource.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? location,

  /// Required. The user-provided identifier of the `ManagementDnsZoneBinding` resource to be created. This identifier must be unique among `ManagementDnsZoneBinding` resources within the parent and becomes the final token in the name URI. The identifier must meet the following requirements: * Only contains 1-63 alphanumeric characters and hyphens * Begins with an alphabetical character * Ends with a non-hyphen character * Not formatted as a UUID * Complies with [RFC 1034](https://datatracker.ietf.org/doc/html/rfc1034) (section 3.5)
  required final pulumi.Input<String> managementDnsZoneBindingId,
  required final pulumi.Input<String> privateCloudId,
  final pulumi.Input<String?>? project,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server guarantees that a request doesn't result in creation of duplicate commitments for at least 60 minutes. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if the original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Network to bind is a VMware Engine network. Specify the name in the following form for VMware engine network: `projects/{project}/locations/global/vmwareEngineNetworks/{vmware_engine_network_id}`. `{project}` can either be a project number or a project ID.
  final pulumi.Input<String?>? vmwareEngineNetwork,

  /// Network to bind is a standard consumer VPC. Specify the name in the following form for consumer VPC network: `projects/{project}/global/networks/{network_id}`. `{project}` can either be a project number or a project ID.
  final pulumi.Input<String?>? vpcNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'location': ?location,
      'managementDnsZoneBindingId': managementDnsZoneBindingId,
      'privateCloudId': privateCloudId,
      'project': ?project,
      'requestId': ?requestId,
      'vmwareEngineNetwork': ?vmwareEngineNetwork,
      'vpcNetwork': ?vpcNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementDnsZoneBindingId: pulumi.decodeInput(
        map['managementDnsZoneBindingId'],
        pulumi.decodeString,
      ),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      vmwareEngineNetwork: pulumi.decodeOptionalInput(
        map['vmwareEngineNetwork'],
        pulumi.decodeString,
      ),
      vpcNetwork: pulumi.decodeOptionalInput(
        map['vpcNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
