// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_get_links_get_links_args_doc}
/// Arguments for getLinks.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_get_links_get_links_args_doc}
class const GetLinksArgs({
  /// ID of the Global Network of the links to retrieve.
  required final pulumi.Input<String> globalNetworkId,

  /// Link provider to retrieve.
  final pulumi.Input<String?>? providerName,

  /// ID of the site of the links to retrieve.
  final pulumi.Input<String?>? siteId,

  /// Restricts the list to the links with these tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Link type to retrieve.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalNetworkId': globalNetworkId,
      'providerName': ?providerName,
      'siteId': ?siteId,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalNetworkId: pulumi.decodeInput(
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
