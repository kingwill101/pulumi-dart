// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_location.dart';

/// {@template pulumi_networkmanager_site_site_args_doc}
/// The set of arguments for Site.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_site_site_args_doc}
class const SiteArgs({
  /// Description of the Site.
  final pulumi.Input<String?>? description,

  /// ID of the Global Network to create the site in.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> globalNetworkId,

  /// Site location. See below.
  final pulumi.Input<SiteLocation?>? location,

  /// Key-value tags for the Site. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'globalNetworkId': globalNetworkId,
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            SiteLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        SiteLocation.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
