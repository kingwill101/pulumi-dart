// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_resolution_properties_response.dart';
import 'manual_resolution_properties_response.dart';

/// Defines the dependency of the move resource.
class const MoveResourceDependencyResponse({
  /// Defines the properties for automatic resolution.
  final pulumi.Input<AutomaticResolutionPropertiesResponse?>?
  automaticResolution,

  /// Defines the dependency type.
  final pulumi.Input<String?>? dependencyType,

  /// Gets the source ARM ID of the dependent resource.
  final pulumi.Input<String?>? id,

  /// Gets or sets a value indicating whether the dependency is optional.
  final pulumi.Input<String?>? isOptional,

  /// Defines the properties for manual resolution.
  final pulumi.Input<ManualResolutionPropertiesResponse?>? manualResolution,

  /// Gets the dependency resolution status.
  final pulumi.Input<String?>? resolutionStatus,

  /// Defines the resolution type.
  final pulumi.Input<String?>? resolutionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticResolution':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticResolutionPropertiesResponse,
            Map<String, dynamic>
          >(automaticResolution, (value) => value.toMap()),
      'dependencyType': ?dependencyType,
      'id': ?id,
      'isOptional': ?isOptional,
      'manualResolution':
          ?pulumi.Input.mapOptionalInputValue<
            ManualResolutionPropertiesResponse,
            Map<String, dynamic>
          >(manualResolution, (value) => value.toMap()),
      'resolutionStatus': ?resolutionStatus,
      'resolutionType': ?resolutionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticResolution: pulumi.decodeOptionalObjectInput(
        map['automaticResolution'],
        AutomaticResolutionPropertiesResponse.fromMap,
      ),
      dependencyType: pulumi.decodeOptionalInput(
        map['dependencyType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isOptional: pulumi.decodeOptionalInput(
        map['isOptional'],
        pulumi.decodeString,
      ),
      manualResolution: pulumi.decodeOptionalObjectInput(
        map['manualResolution'],
        ManualResolutionPropertiesResponse.fromMap,
      ),
      resolutionStatus: pulumi.decodeOptionalInput(
        map['resolutionStatus'],
        pulumi.decodeString,
      ),
      resolutionType: pulumi.decodeOptionalInput(
        map['resolutionType'],
        pulumi.decodeString,
      ),
    );
  }
}
