// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the move collection properties.
class const MoveCollectionProperties({
  /// Gets or sets the move region which indicates the region where the VM Regional to Zonal move will be conducted.
  final pulumi.Input<String?>? moveRegion,

  /// Defines the MoveType.
  final pulumi.Input<dynamic>? moveType,

  /// Gets or sets the source region.
  final pulumi.Input<String?>? sourceRegion,

  /// Gets or sets the target region.
  final pulumi.Input<String?>? targetRegion,

  /// Gets or sets the version of move collection.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'moveRegion': ?moveRegion,
      'moveType': ?moveType,
      'sourceRegion': ?sourceRegion,
      'targetRegion': ?targetRegion,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moveRegion: pulumi.decodeOptionalInput(
        map['moveRegion'],
        pulumi.decodeString,
      ),
      moveType: pulumi.decodeOptionalInput(map['moveType'], (value) => value),
      sourceRegion: pulumi.decodeOptionalInput(
        map['sourceRegion'],
        pulumi.decodeString,
      ),
      targetRegion: pulumi.decodeOptionalInput(
        map['targetRegion'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
