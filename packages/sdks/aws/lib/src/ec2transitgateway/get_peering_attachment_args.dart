// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_peering_attachment_filter.dart';

/// {@template pulumi_ec2transitgateway_get_peering_attachment_get_peering_attachment_args_doc}
/// Arguments for getPeeringAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_get_peering_attachment_get_peering_attachment_args_doc}
class const GetPeeringAttachmentArgs({
  /// One or more configuration blocks containing name-values filters. Detailed below.
  final pulumi.Input<List<GetPeeringAttachmentFilter>?>? filters,

  /// Identifier of the EC2 Transit Gateway Peering Attachment.
  final pulumi.Input<String?>? id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Mapping of tags, each pair of which must exactly match
  /// a pair on the specific EC2 Transit Gateway Peering Attachment to retrieve.
  ///
  /// More complex filters can be expressed using one or more `filter` sub-blocks,
  /// which take the following arguments:
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPeeringAttachmentFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetPeeringAttachmentFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetPeeringAttachmentFilter.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
