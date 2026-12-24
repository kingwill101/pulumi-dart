// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_peering_attachments_filter.dart';

/// Result data returned by getPeeringAttachments.
class const GetPeeringAttachmentsResult({
  final List<GetPeeringAttachmentsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of all attachments IDs matching the filter. You can retrieve more information about the attachment using the aws.ec2transitgateway.PeeringAttachment data source, searching by identifier.
  final List<String>? ids,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPeeringAttachmentsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ids': ?ids,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetPeeringAttachmentsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
