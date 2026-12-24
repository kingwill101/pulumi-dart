// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_attachments_service_attachment.dart';

/// Result data returned by getServiceAttachments.
class const GetServiceAttachmentsResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,

  /// The region of the service attachment.
  final String? region,

  /// A list of service attachments matching the provided filter. Each
  /// element contains:
  final List<GetServiceAttachmentsServiceAttachment>? serviceAttachments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'project': ?project,
      'region': ?region,
      'serviceAttachments': ?switch (serviceAttachments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceAttachmentsServiceAttachment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceAttachments: pulumi.decodeOptional(
        map['serviceAttachments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceAttachmentsServiceAttachment.fromMap,
        ),
      ),
    );
  }
}
