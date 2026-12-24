// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'move_collection_properties_response_errors.dart';

/// Defines the move collection properties.
class const MoveCollectionPropertiesResponse({
  /// Defines the move collection errors.
  required final pulumi.Input<MoveCollectionPropertiesResponseErrors> errors,

  /// Gets or sets the move region which indicates the region where the VM Regional to Zonal move will be conducted.
  final pulumi.Input<String?>? moveRegion,

  /// Defines the MoveType.
  final pulumi.Input<String?>? moveType,

  /// Defines the provisioning states.
  required final pulumi.Input<String> provisioningState,

  /// Gets or sets the source region.
  final pulumi.Input<String?>? sourceRegion,

  /// Gets or sets the target region.
  final pulumi.Input<String?>? targetRegion,

  /// Gets or sets the version of move collection.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          pulumi.Input.mapInputValue<
            MoveCollectionPropertiesResponseErrors,
            Map<String, dynamic>
          >(errors, (value) => value.toMap()),
      'moveRegion': ?moveRegion,
      'moveType': ?moveType,
      'provisioningState': provisioningState,
      'sourceRegion': ?sourceRegion,
      'targetRegion': ?targetRegion,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeObjectInput(
        map['errors'],
        MoveCollectionPropertiesResponseErrors.fromMap,
      ),
      moveRegion: pulumi.decodeOptionalInput(
        map['moveRegion'],
        pulumi.decodeString,
      ),
      moveType: pulumi.decodeOptionalInput(
        map['moveType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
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
