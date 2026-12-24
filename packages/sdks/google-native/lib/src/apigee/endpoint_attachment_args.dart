// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_endpoint_attachment_args_doc}
/// The set of arguments for EndpointAttachment.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_endpoint_attachment_args_doc}
class const EndpointAttachmentArgs({
  /// ID to use for the endpoint attachment. ID must start with a lowercase letter followed by up to 31 lowercase letters, numbers, or hyphens, and cannot end with a hyphen. The minimum length is 2.
  final pulumi.Input<String?>? endpointAttachmentId,

  /// Location of the endpoint attachment.
  final pulumi.Input<String?>? location,

  /// Name of the endpoint attachment. Use the following structure in your request: `organizations/{org}/endpointAttachments/{endpoint_attachment}`
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Format: projects/*/regions/*/serviceAttachments/*
  final pulumi.Input<String?>? serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointAttachmentId': ?endpointAttachmentId,
      'location': ?location,
      'name': ?name,
      'organizationId': organizationId,
      'serviceAttachment': ?serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointAttachmentId: pulumi.decodeOptionalInput(
        map['endpointAttachmentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeOptionalInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
