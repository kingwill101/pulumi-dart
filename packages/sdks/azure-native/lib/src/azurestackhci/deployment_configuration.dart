// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_units.dart';

/// Deployment Configuration
class const DeploymentConfiguration({
  /// Scale units will contains list of deployment data
  required final pulumi.Input<List<ScaleUnits>> scaleUnits,

  /// deployment template version
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scaleUnits':
          pulumi.Input.mapInputValue<
            List<ScaleUnits>,
            List<Map<String, dynamic>>
          >(
            scaleUnits,
            (value) =>
                pulumi.Input.encodeList<ScaleUnits, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleUnits: pulumi.decodeInput(
        map['scaleUnits'],
        (value) => pulumi.decodeObjectList(value, ScaleUnits.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
