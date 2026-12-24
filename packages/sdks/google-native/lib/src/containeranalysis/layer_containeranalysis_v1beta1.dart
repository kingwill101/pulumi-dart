// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'layer_directive_containeranalysis_v1beta1.dart';

/// Layer holds metadata specific to a layer of a Docker image.
class const LayerContaineranalysisV1beta1({
  /// The recovered arguments to the Dockerfile directive.
  final pulumi.Input<String?>? arguments,

  /// The recovered Dockerfile directive used to construct this layer.
  required final pulumi.Input<LayerDirectiveContaineranalysisV1beta1> directive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'directive':
          pulumi.Input.mapInputValue<
            LayerDirectiveContaineranalysisV1beta1,
            String
          >(directive, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        pulumi.decodeString,
      ),
      directive: pulumi.decodeEnumInput(
        map['directive'],
        LayerDirectiveContaineranalysisV1beta1.fromValue,
      ),
    );
  }
}
