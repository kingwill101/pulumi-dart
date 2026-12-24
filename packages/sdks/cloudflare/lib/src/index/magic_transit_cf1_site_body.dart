// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_cf1_site_body_location.dart';

class const MagicTransitCf1SiteBody({
  final pulumi.Input<String?>? createdOn,

  /// A human-provided description of the CF1 Site.
  final pulumi.Input<String?>? description,

  /// Identifier
  final pulumi.Input<String?>? id,
  final pulumi.Input<MagicTransitCf1SiteBodyLocation?>? location,
  final pulumi.Input<String?>? modifiedOn,

  /// A human-provided name describing the CF1 Site that should be unique within the account.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'description': ?description,
      'id': ?id,
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitCf1SiteBodyLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'modifiedOn': ?modifiedOn,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        MagicTransitCf1SiteBodyLocation.fromMap,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
