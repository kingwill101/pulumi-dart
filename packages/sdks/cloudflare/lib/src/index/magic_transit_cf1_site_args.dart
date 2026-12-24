// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_cf1_site_body.dart';
import 'magic_transit_cf1_site_location.dart';

/// {@template pulumi_index_magic_transit_cf1_site_magic_transit_cf1_site_args_doc}
/// The set of arguments for MagicTransitCf1Site.
/// {@endtemplate}
/// {@macro pulumi_index_magic_transit_cf1_site_magic_transit_cf1_site_args_doc}
class const MagicTransitCf1SiteArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<List<MagicTransitCf1SiteBody>> bodies,

  /// A human-provided description of the CF1 Site.
  final pulumi.Input<String?>? description,
  final pulumi.Input<MagicTransitCf1SiteLocation?>? location,

  /// A human-provided name describing the CF1 Site that should be unique within the account.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bodies':
          pulumi.Input.mapInputValue<
            List<MagicTransitCf1SiteBody>,
            List<Map<String, dynamic>>
          >(
            bodies,
            (value) =>
                pulumi.Input.encodeList<
                  MagicTransitCf1SiteBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitCf1SiteLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bodies: pulumi.decodeInput(
        map['bodies'],
        (value) =>
            pulumi.decodeObjectList(value, MagicTransitCf1SiteBody.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        MagicTransitCf1SiteLocation.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
