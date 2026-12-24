// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_attachment_connected_endpoint_response_compute_beta.dart';

/// Result data returned by getNetworkAttachment.
class const GetNetworkAttachmentComputeBetaResult({
  /// An array of connections for all the producers connected to this network attachment.
  final List<NetworkAttachmentConnectedEndpointResponseComputeBeta>?
  connectionEndpoints,
  final String? connectionPreference,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Fingerprint of this resource. A hash of the contents stored in this object. This field is used in optimistic locking. An up-to-date fingerprint must be provided in order to patch.
  final String? fingerprint,

  /// Type of the resource.
  final String? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// The URL of the network which the Network Attachment belongs to. Practically it is inferred by fetching the network of the first subnetwork associated. Because it is required that all the subnetworks must be from the same network, it is assured that the Network Attachment belongs to the same network as all the subnetworks.
  final String? network,

  /// Projects that are allowed to connect to this network attachment. The project can be specified using its id or number.
  final List<String>? producerAcceptLists,

  /// Projects that are not allowed to connect to this network attachment. The project can be specified using its id or number.
  final List<String>? producerRejectLists,

  /// URL of the region where the network attachment resides. This field applies only to the region resource. You must specify this field as part of the HTTP request URL. It is not settable as a field in the request body.
  final String? region,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource's resource id.
  final String? selfLinkWithId,

  /// An array of URLs where each entry is the URL of a subnet provided by the service consumer to use for endpoints in the producers that connect to this network attachment.
  final List<String>? subnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionEndpoints': ?switch (connectionEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkAttachmentConnectedEndpointResponseComputeBeta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectionPreference': ?connectionPreference,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'kind': ?kind,
      'name': ?name,
      'network': ?network,
      'producerAcceptLists': ?producerAcceptLists,
      'producerRejectLists': ?producerRejectLists,
      'region': ?region,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'subnetworks': ?subnetworks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionEndpoints: pulumi.decodeOptional(
        map['connectionEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkAttachmentConnectedEndpointResponseComputeBeta.fromMap,
        ),
      ),
      connectionPreference: pulumi.decodeOptional(
        map['connectionPreference'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      producerAcceptLists: pulumi.decodeOptional(
        map['producerAcceptLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      producerRejectLists: pulumi.decodeOptional(
        map['producerRejectLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      subnetworks: pulumi.decodeOptional(
        map['subnetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
