// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_attachment_connection_endpoint.dart';

/// Result data returned by getNetworkAttachment.
class const GetNetworkAttachmentResult({
  final List<GetNetworkAttachmentConnectionEndpoint>? connectionEndpoints,
  final String? connectionPreference,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final String? fingerprint,
  final String? id,
  final String? kind,
  final String? name,
  final String? network,
  final List<String>? producerAcceptLists,
  final List<String>? producerRejectLists,
  final String? project,
  final String? region,
  final String? selfLink,
  final String? selfLinkWithId,
  final List<String>? subnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionEndpoints': ?switch (connectionEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkAttachmentConnectionEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectionPreference': ?connectionPreference,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'id': ?id,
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
      connectionEndpoints: pulumi.decodeOptional(
        map['connectionEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkAttachmentConnectionEndpoint.fromMap,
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
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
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
