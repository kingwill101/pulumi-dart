// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'geo_match_set_geo_match_constraint.dart';

/// {@template pulumi_waf_geo_match_set_geo_match_set_args_doc}
/// The set of arguments for GeoMatchSet.
/// {@endtemplate}
/// {@macro pulumi_waf_geo_match_set_geo_match_set_args_doc}
class GeoMatchSetArgs {
  /// GeoMatchConstraint objects that contain the country for AWS WAF to search for. See `geoMatchConstraint` Block below for details.
  final pulumi.Input<List<GeoMatchSetGeoMatchConstraint>?>? geoMatchConstraints;
  /// Name or description of the GeoMatchSet.
  final pulumi.Input<String?>? name;

  /// Creates a new [GeoMatchSetArgs].
  /// [geoMatchConstraints] GeoMatchConstraint objects that contain the country for AWS WAF to search for. See `geoMatchConstraint` Block below for details.
  /// [name] Name or description of the GeoMatchSet.
  const GeoMatchSetArgs({
    this.geoMatchConstraints,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoMatchConstraints': ?pulumi.Input.mapOptionalInputValue<List<GeoMatchSetGeoMatchConstraint>, List<Map<String, dynamic>>>(geoMatchConstraints, (value) => pulumi.Input.encodeList<GeoMatchSetGeoMatchConstraint, Map<String, dynamic>>(value, (value) => value.toMap())),
      'name': ?name,
    };
  }

  factory GeoMatchSetArgs.fromMap(Map<String, dynamic> map) {
    return GeoMatchSetArgs(
      geoMatchConstraints: (() { final guardedValue = map['geoMatchConstraints']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<GeoMatchSetGeoMatchConstraint>(guardedValue, (value) => GeoMatchSetGeoMatchConstraint.fromMap((value as Map).cast<String, dynamic>()))); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
