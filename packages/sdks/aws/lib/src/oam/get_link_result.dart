// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_link_link_configuration.dart';

/// Result data returned by getLink.
class const GetLinkResult({
  /// ARN of the link.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Label that is assigned to this link.
  final String? label,

  /// Human-readable name used to identify this source account when you are viewing data from it in the monitoring account.
  final String? labelTemplate,

  /// Configuration for creating filters that specify that only some metric namespaces or log groups are to be shared from the source account to the monitoring account. See `linkConfiguration` Block for details.
  final List<GetLinkLinkConfiguration>? linkConfigurations,

  /// ID string that AWS generated as part of the link ARN.
  final String? linkId,
  final String? linkIdentifier,
  final String? region,

  /// Types of data that the source account shares with the monitoring account.
  final List<String>? resourceTypes,

  /// ARN of the sink that is used for this link.
  final String? sinkArn,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'label': ?label,
      'labelTemplate': ?labelTemplate,
      'linkConfigurations': ?switch (linkConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLinkLinkConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'linkId': ?linkId,
      'linkIdentifier': ?linkIdentifier,
      'region': ?region,
      'resourceTypes': ?resourceTypes,
      'sinkArn': ?sinkArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
      labelTemplate: pulumi.decodeOptional(
        map['labelTemplate'],
        pulumi.decodeString,
      ),
      linkConfigurations: pulumi.decodeOptional(
        map['linkConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetLinkLinkConfiguration.fromMap),
      ),
      linkId: pulumi.decodeOptional(map['linkId'], pulumi.decodeString),
      linkIdentifier: pulumi.decodeOptional(
        map['linkIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceTypes: pulumi.decodeOptional(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sinkArn: pulumi.decodeOptional(map['sinkArn'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
