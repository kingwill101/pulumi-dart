// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_core_get_extended_locations_get_extended_locations_args_doc}
/// Arguments for getExtendedLocations.
/// {@endtemplate}
/// {@macro pulumi_core_get_extended_locations_get_extended_locations_args_doc}
class const GetExtendedLocationsArgs({
  /// The Azure location to retrieve the Extended Locations for.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
