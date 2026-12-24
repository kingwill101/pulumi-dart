// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geo_match_set_geo_match_constraint.dart';

/// Input properties used for looking up and filtering GeoMatchSet resources.
class const GeoMatchSetState({
  /// ARN.
  final pulumi.Input<String?>? arn,

  /// GeoMatchConstraint objects that contain the country for AWS WAF to search for. See `geoMatchConstraint` Block below for details.
  final pulumi.Input<List<GeoMatchSetGeoMatchConstraint>?>? geoMatchConstraints,

  /// Name or description of the GeoMatchSet.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      geoMatchConstraints: pulumi.decodeOptionalInput(
        map['geoMatchConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GeoMatchSetGeoMatchConstraint.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
