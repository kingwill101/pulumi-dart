// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_runtime_handler_features_patch.dart';

/// NodeRuntimeHandler is a set of runtime handler information.
class const NodeRuntimeHandlerPatch({
  /// Supported features.
  final pulumi.Input<NodeRuntimeHandlerFeaturesPatch?>? features,

  /// Runtime handler name. Empty for the default runtime handler.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            NodeRuntimeHandlerFeaturesPatch,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      features: pulumi.decodeOptionalObjectInput(
        map['features'],
        NodeRuntimeHandlerFeaturesPatch.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
