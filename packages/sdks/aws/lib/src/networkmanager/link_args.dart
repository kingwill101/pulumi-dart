// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_bandwidth.dart';

/// {@template pulumi_networkmanager_link_link_args_doc}
/// The set of arguments for Link.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_link_link_args_doc}
class const LinkArgs({
  /// Upload speed and download speed in Mbps. See below.
  required final pulumi.Input<LinkBandwidth> bandwidth,

  /// Description of the link.
  final pulumi.Input<String?>? description,

  /// ID of the global network.
  required final pulumi.Input<String> globalNetworkId,

  /// Provider of the link.
  final pulumi.Input<String?>? providerName,

  /// ID of the site.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> siteId,

  /// Key-value tags for the link. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of the link.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidth':
          pulumi.Input.mapInputValue<LinkBandwidth, Map<String, dynamic>>(
            bandwidth,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'globalNetworkId': globalNetworkId,
      'providerName': ?providerName,
      'siteId': siteId,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidth: pulumi.decodeObjectInput(
        map['bandwidth'],
        LinkBandwidth.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
