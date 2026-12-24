// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principal_response.dart';

/// Maintenance Mode
class MaintenanceModeConfigurationModelResponse {
  /// Justification for entering or exiting Maintenance Mode
  final pulumi.Input<String?>? justification;

  /// Current mode of Maintenance Mode Configuration
  final pulumi.Input<String> mode;

  /// The user, group or service principal object affected by Maintenance Mode
  final pulumi.Input<List<PrincipalResponse>?>? principals;

  /// Creates a new [MaintenanceModeConfigurationModelResponse].
  /// [justification] Justification for entering or exiting Maintenance Mode
  /// [mode] Current mode of Maintenance Mode Configuration
  /// [principals] The user, group or service principal object affected by Maintenance Mode
  new({
    pulumi.Input<String?>? justification,
    pulumi.Input<String>? mode,
    this.principals,
  }) : justification = justification ?? pulumi.Input.fromValue('Off'),
       mode = mode ?? pulumi.Input.fromValue('Off');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'justification': ?justification,
      'mode': mode,
      'principals':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrincipalResponse>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<
                  PrincipalResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      justification: pulumi.decodeOptionalInput(
        map['justification'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(value, PrincipalResponse.fromMap),
      ),
    );
  }
}
