// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeRuntimeHandlerFeatures is a set of features implemented by the runtime handler.
class const NodeRuntimeHandlerFeaturesPatch({
  /// RecursiveReadOnlyMounts is set to true if the runtime handler supports RecursiveReadOnlyMounts.
  final pulumi.Input<bool?>? recursiveReadOnlyMounts,

  /// UserNamespaces is set to true if the runtime handler supports UserNamespaces, including for volumes.
  final pulumi.Input<bool?>? userNamespaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recursiveReadOnlyMounts': ?recursiveReadOnlyMounts,
      'userNamespaces': ?userNamespaces,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recursiveReadOnlyMounts: pulumi.decodeOptionalInput(
        map['recursiveReadOnlyMounts'],
        pulumi.decodeBool,
      ),
      userNamespaces: pulumi.decodeOptionalInput(
        map['userNamespaces'],
        pulumi.decodeBool,
      ),
    );
  }
}
