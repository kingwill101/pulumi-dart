// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principal.dart';

/// Maintenance Mode
class MaintenanceModeConfigurationModel {
  /// Justification for entering or exiting Maintenance Mode
  final pulumi.Input<dynamic>? justification;

  /// Current mode of Maintenance Mode Configuration
  final pulumi.Input<dynamic> mode;

  /// The user, group or service principal object affected by Maintenance Mode
  final pulumi.Input<List<Principal>?>? principals;

  /// Creates a new [MaintenanceModeConfigurationModel].
  /// [justification] Justification for entering or exiting Maintenance Mode
  /// [mode] Current mode of Maintenance Mode Configuration
  /// [principals] The user, group or service principal object affected by Maintenance Mode
  new({
    pulumi.Input<dynamic>? justification,
    pulumi.Input<dynamic>? mode,
    this.principals,
  }) : justification = justification ?? pulumi.Input.fromValue('Off'),
       mode = mode ?? pulumi.Input.fromValue('Off');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'justification': ?justification,
      'mode': mode,
      'principals':
          ?pulumi.Input.mapOptionalInputValue<
            List<Principal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) => pulumi.Input.encodeList<Principal, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      justification: pulumi.decodeOptionalInput(
        map['justification'],
        (value) => value,
      ),
      mode: pulumi.decodeInput(map['mode'], (value) => value),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(value, Principal.fromMap),
      ),
    );
  }
}
