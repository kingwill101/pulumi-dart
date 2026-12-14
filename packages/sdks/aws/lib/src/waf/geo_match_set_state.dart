// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'geo_match_set_geo_match_constraint.dart';

/// Input properties used for looking up and filtering GeoMatchSet resources.
class GeoMatchSetState {
  /// ARN.
  final pulumi.Input<String?>? arn;
  /// GeoMatchConstraint objects that contain the country for AWS WAF to search for. See `geoMatchConstraint` Block below for details.
  final pulumi.Input<List<GeoMatchSetGeoMatchConstraint>?>? geoMatchConstraints;
  /// Name or description of the GeoMatchSet.
  final pulumi.Input<String?>? name;

  /// Creates a new [GeoMatchSetState].
  /// [arn] ARN.
  /// [geoMatchConstraints] GeoMatchConstraint objects that contain the country for AWS WAF to search for. See `geoMatchConstraint` Block below for details.
  /// [name] Name or description of the GeoMatchSet.
  const GeoMatchSetState({
    this.arn,
    this.geoMatchConstraints,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'geoMatchConstraints': ?pulumi.Input.mapOptionalInputValue<List<GeoMatchSetGeoMatchConstraint>, List<Map<String, dynamic>>>(geoMatchConstraints, (value) => pulumi.Input.encodeList<GeoMatchSetGeoMatchConstraint, Map<String, dynamic>>(value, (value) => value.toMap())),
      'name': ?name,
    };
  }

  factory GeoMatchSetState.fromMap(Map<String, dynamic> map) {
    return GeoMatchSetState(
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      geoMatchConstraints: (() { final guardedValue = map['geoMatchConstraints']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<GeoMatchSetGeoMatchConstraint>(guardedValue, (value) => GeoMatchSetGeoMatchConstraint.fromMap((value as Map).cast<String, dynamic>()))); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
