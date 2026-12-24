// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a Stage.
class const StagePropertiesResponse({
  final pulumi.Input<List<String>?>? dependencies,
  final pulumi.Input<String?>? gitEnvironment,

  /// Stage Name
  final pulumi.Input<String?>? stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependencies': ?dependencies,
      'gitEnvironment': ?gitEnvironment,
      'stageName': ?stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependencies: pulumi.decodeOptionalInput(
        map['dependencies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gitEnvironment: pulumi.decodeOptionalInput(
        map['gitEnvironment'],
        pulumi.decodeString,
      ),
      stageName: pulumi.decodeOptionalInput(
        map['stageName'],
        pulumi.decodeString,
      ),
    );
  }
}
