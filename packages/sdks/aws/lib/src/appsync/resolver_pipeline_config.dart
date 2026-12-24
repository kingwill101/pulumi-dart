// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResolverPipelineConfig({
  /// List of Function objects.
  final pulumi.Input<List<String>?>? functions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'functions': ?functions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
