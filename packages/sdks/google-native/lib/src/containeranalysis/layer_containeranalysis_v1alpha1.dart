// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'layer_directive.dart';

/// Layer holds metadata specific to a layer of a Docker image.
class const LayerContaineranalysisV1alpha1({
  /// The recovered arguments to the Dockerfile directive.
  final pulumi.Input<String?>? arguments,

  /// The recovered Dockerfile directive used to construct this layer.
  final pulumi.Input<LayerDirective?>? directive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'directive': ?pulumi.Input.mapOptionalInputValue<LayerDirective, String>(
        directive,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        pulumi.decodeString,
      ),
      directive: pulumi.decodeEnumOptionalInput(
        map['directive'],
        LayerDirective.fromValue,
      ),
    );
  }
}
