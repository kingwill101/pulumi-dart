// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_attachment_connection_endpoint.dart';

/// Input properties used for looking up and filtering NetworkAttachment resources.
class const NetworkAttachmentState({
  /// An array of connections for all the producers connected to this network attachment.
  /// Structure is documented below.
  final pulumi.Input<List<NetworkAttachmentConnectionEndpoint>?>?
  connectionEndpoints,

  /// The connection preference of service attachment. The value can be set to ACCEPT_AUTOMATIC. An ACCEPT_AUTOMATIC service attachment is one that always accepts the connection from consumer forwarding rules.
  /// Possible values are: `ACCEPT_AUTOMATIC`, `ACCEPT_MANUAL`, `INVALID`.
  final pulumi.Input<String?>? connectionPreference,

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

  /// Fingerprint of this resource. A hash of the contents stored in this object. This
  /// field is used in optimistic locking. An up-to-date fingerprint must be provided in order to patch.
  final pulumi.Input<String?>? fingerprint,

  /// Type of the resource.
  final pulumi.Input<String?>? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression a-z? which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// The URL of the network which the Network Attachment belongs to. Practically it is inferred by fetching the network of the first subnetwork associated.
  /// Because it is required that all the subnetworks must be from the same network, it is assured that the Network Attachment belongs to the same network as all the subnetworks.
  final pulumi.Input<String?>? network,

  /// Projects that are allowed to connect to this network attachment. The project can be specified using its id or number.
  final pulumi.Input<List<String>?>? producerAcceptLists,

  /// Projects that are not allowed to connect to this network attachment. The project can be specified using its id or number.
  final pulumi.Input<List<String>?>? producerRejectLists,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// URL of the region where the network attachment resides. This field applies only to the region resource. You must specify this field as part of the HTTP request URL. It is not settable as a field in the request body.
  final pulumi.Input<String?>? region,

  /// Server-defined URL for the resource.
  final pulumi.Input<String?>? selfLink,

  /// Server-defined URL for this resource's resource id.
  final pulumi.Input<String?>? selfLinkWithId,

  /// An array of URLs where each entry is the URL of a subnet provided by the service consumer to use for endpoints in the producers that connect to this network attachment.
  final pulumi.Input<List<String>?>? subnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkAttachmentConnectionEndpoint>,
            List<Map<String, dynamic>>
          >(
            connectionEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkAttachmentConnectionEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionPreference': ?connectionPreference,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'kind': ?kind,
      'name': ?name,
      'network': ?network,
      'producerAcceptLists': ?producerAcceptLists,
      'producerRejectLists': ?producerRejectLists,
      'project': ?project,
      'region': ?region,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'subnetworks': ?subnetworks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionEndpoints: pulumi.decodeOptionalInput(
        map['connectionEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkAttachmentConnectionEndpoint.fromMap,
        ),
      ),
      connectionPreference: pulumi.decodeOptionalInput(
        map['connectionPreference'],
        pulumi.decodeString,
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
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      producerAcceptLists: pulumi.decodeOptionalInput(
        map['producerAcceptLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      producerRejectLists: pulumi.decodeOptionalInput(
        map['producerRejectLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      selfLinkWithId: pulumi.decodeOptionalInput(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      subnetworks: pulumi.decodeOptionalInput(
        map['subnetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
