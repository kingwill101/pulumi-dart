// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_cf1_site_body.dart';
import 'magic_transit_cf1_site_location.dart';

/// Input properties used for looking up and filtering MagicTransitCf1Site resources.
class const MagicTransitCf1SiteState({
  /// Identifier
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<List<MagicTransitCf1SiteBody>?>? bodies,
  final pulumi.Input<String?>? createdOn,

  /// A human-provided description of the CF1 Site.
  final pulumi.Input<String?>? description,
  final pulumi.Input<MagicTransitCf1SiteLocation?>? location,
  final pulumi.Input<String?>? modifiedOn,

  /// A human-provided name describing the CF1 Site that should be unique within the account.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bodies':
          ?pulumi.Input.mapOptionalInputValue<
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
      'createdOn': ?createdOn,
      'description': ?description,
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitCf1SiteLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'modifiedOn': ?modifiedOn,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bodies: pulumi.decodeOptionalInput(
        map['bodies'],
        (value) =>
            pulumi.decodeObjectList(value, MagicTransitCf1SiteBody.fromMap),
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        MagicTransitCf1SiteLocation.fromMap,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
