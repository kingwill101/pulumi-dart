// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_units_response.dart';

/// Deployment Configuration
class const DeploymentConfigurationResponse({
  /// Scale units will contains list of deployment data
  required final pulumi.Input<List<ScaleUnitsResponse>> scaleUnits,

  /// deployment template version
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scaleUnits':
          pulumi.Input.mapInputValue<
            List<ScaleUnitsResponse>,
            List<Map<String, dynamic>>
          >(
            scaleUnits,
            (value) =>
                pulumi.Input.encodeList<
                  ScaleUnitsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleUnits: pulumi.decodeInput(
        map['scaleUnits'],
        (value) => pulumi.decodeObjectList(value, ScaleUnitsResponse.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
