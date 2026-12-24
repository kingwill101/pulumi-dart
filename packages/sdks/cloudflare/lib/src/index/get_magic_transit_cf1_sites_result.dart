// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_cf1_sites_result_location.dart';

class const GetMagicTransitCf1SitesResult({
  required final pulumi.Input<String> createdOn,

  /// A human-provided description of the CF1 Site.
  required final pulumi.Input<String> description,

  /// Identifier
  required final pulumi.Input<String> id,
  required final pulumi.Input<GetMagicTransitCf1SitesResultLocation> location,
  required final pulumi.Input<String> modifiedOn,

  /// A human-provided name describing the CF1 Site that should be unique within the account.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'description': description,
      'id': id,
      'location':
          pulumi.Input.mapInputValue<
            GetMagicTransitCf1SitesResultLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'modifiedOn': modifiedOn,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeObjectInput(
        map['location'],
        GetMagicTransitCf1SitesResultLocation.fromMap,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
