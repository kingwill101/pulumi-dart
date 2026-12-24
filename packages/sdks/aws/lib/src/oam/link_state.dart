// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_link_configuration.dart';

/// Input properties used for looking up and filtering Link resources.
class const LinkState({
  /// ARN of the link.
  final pulumi.Input<String?>? arn,

  /// Label that is assigned to this link.
  final pulumi.Input<String?>? label,

  /// Human-readable name to use to identify this source account when you are viewing data from it in the monitoring account.
  final pulumi.Input<String?>? labelTemplate,

  /// Configuration for creating filters that specify that only some metric namespaces or log groups are to be shared from the source account to the monitoring account. See `linkConfiguration` Block for details.
  final pulumi.Input<LinkLinkConfiguration?>? linkConfiguration,

  /// ID string that AWS generated as part of the link ARN.
  final pulumi.Input<String?>? linkId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Types of data that the source account shares with the monitoring account.
  final pulumi.Input<List<String>?>? resourceTypes,

  /// ARN of the sink that is used for this link.
  final pulumi.Input<String?>? sinkArn,

  /// Identifier of the sink to use to create this link.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? sinkIdentifier,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'label': ?label,
      'labelTemplate': ?labelTemplate,
      'linkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LinkLinkConfiguration,
            Map<String, dynamic>
          >(linkConfiguration, (value) => value.toMap()),
      'linkId': ?linkId,
      'region': ?region,
      'resourceTypes': ?resourceTypes,
      'sinkArn': ?sinkArn,
      'sinkIdentifier': ?sinkIdentifier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      labelTemplate: pulumi.decodeOptionalInput(
        map['labelTemplate'],
        pulumi.decodeString,
      ),
      linkConfiguration: pulumi.decodeOptionalObjectInput(
        map['linkConfiguration'],
        LinkLinkConfiguration.fromMap,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sinkArn: pulumi.decodeOptionalInput(map['sinkArn'], pulumi.decodeString),
      sinkIdentifier: pulumi.decodeOptionalInput(
        map['sinkIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
