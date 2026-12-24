// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geo_match_set_geo_match_constraint.dart';

/// Input properties used for looking up and filtering GeoMatchSet resources.
class const GeoMatchSetState({
  /// Geo Match Constraint objects which contain the country that you want AWS WAF to search for.
  final pulumi.Input<List<GeoMatchSetGeoMatchConstraint>?>? geoMatchConstraints,

  /// Name or description of the Geo Match Set.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoMatchConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<GeoMatchSetGeoMatchConstraint>,
            List<Map<String, dynamic>>
          >(
            geoMatchConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  GeoMatchSetGeoMatchConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoMatchConstraints: pulumi.decodeOptionalInput(
        map['geoMatchConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GeoMatchSetGeoMatchConstraint.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
