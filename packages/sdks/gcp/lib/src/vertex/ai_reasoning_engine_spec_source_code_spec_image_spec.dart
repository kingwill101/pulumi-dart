// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineSpecSourceCodeSpecImageSpec({
  /// Build arguments to be used. They will be passed through --build-arg flags.
  final pulumi.Input<Map<String, String>?>? buildArgs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'buildArgs': ?buildArgs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildArgs: pulumi.decodeOptionalInput(
        map['buildArgs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
