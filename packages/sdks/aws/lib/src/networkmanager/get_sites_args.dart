// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_get_sites_get_sites_args_doc}
/// Arguments for getSites.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_get_sites_get_sites_args_doc}
class const GetSitesArgs({
  /// ID of the Global Network of the sites to retrieve.
  required final pulumi.Input<String> globalNetworkId,

  /// Restricts the list to the sites with these tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'globalNetworkId': globalNetworkId, 'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
