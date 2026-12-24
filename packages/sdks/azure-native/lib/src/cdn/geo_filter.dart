// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geo_filter_actions.dart';

/// Rules defining user's geo access within a CDN endpoint.
class const GeoFilter({
  /// Action of the geo filter, i.e. allow or block access.
  required final pulumi.Input<GeoFilterActions> action,

  /// Two letter country or region codes defining user country or region access in a geo filter, e.g. AU, MX, US.
  required final pulumi.Input<List<String>> countryCodes,

  /// Relative path applicable to geo filter. (e.g. '/mypictures', '/mypicture/kitty.jpg', and etc.)
  required final pulumi.Input<String> relativePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': pulumi.Input.mapInputValue<GeoFilterActions, String>(
        action,
        (value) => value.wireValue,
      ),
      'countryCodes': countryCodes,
      'relativePath': relativePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumInput(map['action'], GeoFilterActions.fromValue),
      countryCodes: pulumi.decodeInput(
        map['countryCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relativePath: pulumi.decodeInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
    );
  }
}
