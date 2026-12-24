// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_attachment_filter.dart';

/// {@template pulumi_ec2transitgateway_get_attachment_get_attachment_args_doc}
/// Arguments for getAttachment.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_get_attachment_get_attachment_args_doc}
class const GetAttachmentArgs({
  /// One or more configuration blocks containing name-values filters. Detailed below.
  final pulumi.Input<List<GetAttachmentFilter>?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the attachment.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the attachment.
  final pulumi.Input<String?>? transitGatewayAttachmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAttachmentFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAttachmentFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetAttachmentFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
    );
  }
}
