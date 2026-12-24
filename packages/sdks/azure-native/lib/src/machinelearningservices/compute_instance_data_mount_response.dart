// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an Aml Instance DataMount.
class const ComputeInstanceDataMountResponse({
  /// who this data mount created by.
  final pulumi.Input<String?>? createdBy,

  /// Error of this data mount.
  final pulumi.Input<String?>? error,

  /// Mount Action.
  final pulumi.Input<String?>? mountAction,

  /// Mount Mode.
  final pulumi.Input<String?>? mountMode,

  /// name of the ComputeInstance data mount.
  final pulumi.Input<String?>? mountName,

  /// Path of this data mount.
  final pulumi.Input<String?>? mountPath,

  /// Mount state.
  final pulumi.Input<String?>? mountState,

  /// The time when the disk mounted.
  final pulumi.Input<String?>? mountedOn,

  /// Source of the ComputeInstance data mount.
  final pulumi.Input<String?>? source,

  /// Data source type.
  final pulumi.Input<String?>? sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdBy': ?createdBy,
      'error': ?error,
      'mountAction': ?mountAction,
      'mountMode': ?mountMode,
      'mountName': ?mountName,
      'mountPath': ?mountPath,
      'mountState': ?mountState,
      'mountedOn': ?mountedOn,
      'source': ?source,
      'sourceType': ?sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      mountAction: pulumi.decodeOptionalInput(
        map['mountAction'],
        pulumi.decodeString,
      ),
      mountMode: pulumi.decodeOptionalInput(
        map['mountMode'],
        pulumi.decodeString,
      ),
      mountName: pulumi.decodeOptionalInput(
        map['mountName'],
        pulumi.decodeString,
      ),
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
      mountState: pulumi.decodeOptionalInput(
        map['mountState'],
        pulumi.decodeString,
      ),
      mountedOn: pulumi.decodeOptionalInput(
        map['mountedOn'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
