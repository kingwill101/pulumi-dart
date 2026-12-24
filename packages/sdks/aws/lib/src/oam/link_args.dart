// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_link_configuration.dart';

/// {@template pulumi_oam_link_link_args_doc}
/// The set of arguments for Link.
/// {@endtemplate}
/// {@macro pulumi_oam_link_link_args_doc}
class const LinkArgs({
  /// Human-readable name to use to identify this source account when you are viewing data from it in the monitoring account.
  required final pulumi.Input<String> labelTemplate,

  /// Configuration for creating filters that specify that only some metric namespaces or log groups are to be shared from the source account to the monitoring account. See `linkConfiguration` Block for details.
  final pulumi.Input<LinkLinkConfiguration?>? linkConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Types of data that the source account shares with the monitoring account.
  required final pulumi.Input<List<String>> resourceTypes,

  /// Identifier of the sink to use to create this link.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> sinkIdentifier,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelTemplate': labelTemplate,
      'linkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LinkLinkConfiguration,
            Map<String, dynamic>
          >(linkConfiguration, (value) => value.toMap()),
      'region': ?region,
      'resourceTypes': resourceTypes,
      'sinkIdentifier': sinkIdentifier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelTemplate: pulumi.decodeInput(
        map['labelTemplate'],
        pulumi.decodeString,
      ),
      linkConfiguration: pulumi.decodeOptionalObjectInput(
        map['linkConfiguration'],
        LinkLinkConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceTypes: pulumi.decodeInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sinkIdentifier: pulumi.decodeInput(
        map['sinkIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
