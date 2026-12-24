// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_bandwidth.dart';

/// Input properties used for looking up and filtering Link resources.
class const LinkState({
  /// Link ARN.
  final pulumi.Input<String?>? arn,

  /// Upload speed and download speed in Mbps. See below.
  final pulumi.Input<LinkBandwidth?>? bandwidth,

  /// Description of the link.
  final pulumi.Input<String?>? description,

  /// ID of the global network.
  final pulumi.Input<String?>? globalNetworkId,

  /// Provider of the link.
  final pulumi.Input<String?>? providerName,

  /// ID of the site.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? siteId,

  /// Key-value tags for the link. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of the link.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bandwidth':
          ?pulumi.Input.mapOptionalInputValue<
            LinkBandwidth,
            Map<String, dynamic>
          >(bandwidth, (value) => value.toMap()),
      'description': ?description,
      'globalNetworkId': ?globalNetworkId,
      'providerName': ?providerName,
      'siteId': ?siteId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bandwidth: pulumi.decodeOptionalObjectInput(
        map['bandwidth'],
        LinkBandwidth.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeOptionalInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
