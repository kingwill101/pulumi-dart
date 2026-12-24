// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for private workstation clusters.
class const PrivateClusterConfigResponseWorkstationsV1beta({
  /// Optional. Additional projects that are allowed to attach to the workstation cluster's service attachment. By default, the workstation cluster's project and the VPC host project (if different) are allowed.
  required final pulumi.Input<List<String>> allowedProjects,

  /// Hostname for the workstation cluster. This field will be populated only when private endpoint is enabled. To access workstations in the workstation cluster, create a new DNS zone mapping this domain name to an internal IP address and a forwarding rule mapping that address to the service attachment.
  required final pulumi.Input<String> clusterHostname,

  /// Immutable. Whether Workstations endpoint is private.
  required final pulumi.Input<bool> enablePrivateEndpoint,

  /// Service attachment URI for the workstation cluster. The service attachemnt is created when private endpoint is enabled. To access workstations in the workstation cluster, configure access to the managed service using [Private Service Connect](https://cloud.google.com/vpc/docs/configure-private-service-connect-services).
  required final pulumi.Input<String> serviceAttachmentUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedProjects': allowedProjects,
      'clusterHostname': clusterHostname,
      'enablePrivateEndpoint': enablePrivateEndpoint,
      'serviceAttachmentUri': serviceAttachmentUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedProjects: pulumi.decodeInput(
        map['allowedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clusterHostname: pulumi.decodeInput(
        map['clusterHostname'],
        pulumi.decodeString,
      ),
      enablePrivateEndpoint: pulumi.decodeInput(
        map['enablePrivateEndpoint'],
        pulumi.decodeBool,
      ),
      serviceAttachmentUri: pulumi.decodeInput(
        map['serviceAttachmentUri'],
        pulumi.decodeString,
      ),
    );
  }
}
