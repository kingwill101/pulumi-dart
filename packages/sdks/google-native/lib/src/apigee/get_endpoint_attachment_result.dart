// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEndpointAttachment.
class const GetEndpointAttachmentResult({
  /// State of the endpoint attachment connection to the service attachment.
  final String? connectionState,

  /// Host that can be used in either the HTTP target endpoint directly or as the host in target server.
  final String? host,

  /// Location of the endpoint attachment.
  final String? location,

  /// Name of the endpoint attachment. Use the following structure in your request: `organizations/{org}/endpointAttachments/{endpoint_attachment}`
  final String? name,

  /// Format: projects/*/regions/*/serviceAttachments/*
  final String? serviceAttachment,

  /// State of the endpoint attachment. Values other than `ACTIVE` mean the resource is not ready to use.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionState': ?connectionState,
      'host': ?host,
      'location': ?location,
      'name': ?name,
      'serviceAttachment': ?serviceAttachment,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionState: pulumi.decodeOptional(
        map['connectionState'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceAttachment: pulumi.decodeOptional(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
