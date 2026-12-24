// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkstationClusterPrivateClusterConfig({
  /// Additional project IDs that are allowed to attach to the workstation cluster's service attachment.
  /// By default, the workstation cluster's project and the VPC host project (if different) are allowed.
  final pulumi.Input<List<String>?>? allowedProjects,

  /// (Output)
  /// Hostname for the workstation cluster.
  /// This field will be populated only when private endpoint is enabled.
  /// To access workstations in the cluster, create a new DNS zone mapping this domain name to an internal IP address and a forwarding rule mapping that address to the service attachment.
  final pulumi.Input<String?>? clusterHostname,

  /// Whether Workstations endpoint is private.
  required final pulumi.Input<bool> enablePrivateEndpoint,

  /// (Output)
  /// Service attachment URI for the workstation cluster.
  /// The service attachment is created when private endpoint is enabled.
  /// To access workstations in the cluster, configure access to the managed service using (Private Service Connect)[https://cloud.google.com/vpc/docs/configure-private-service-connect-services].
  final pulumi.Input<String?>? serviceAttachmentUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedProjects': ?allowedProjects,
      'clusterHostname': ?clusterHostname,
      'enablePrivateEndpoint': enablePrivateEndpoint,
      'serviceAttachmentUri': ?serviceAttachmentUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedProjects: pulumi.decodeOptionalInput(
        map['allowedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterHostname: pulumi.decodeOptionalInput(
        map['clusterHostname'],
        pulumi.decodeString,
      ),
      enablePrivateEndpoint: pulumi.decodeInput(
        map['enablePrivateEndpoint'],
        pulumi.decodeBool,
      ),
      serviceAttachmentUri: pulumi.decodeOptionalInput(
        map['serviceAttachmentUri'],
        pulumi.decodeString,
      ),
    );
  }
}
