// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// `SourceContext` represents information about the source of a protobuf element, like the file in which it is defined.
class const SourceContext({
  /// The path-qualified name of the .proto file that contained the associated protobuf element. For example: `"google/protobuf/source_context.proto"`.
  final pulumi.Input<String?>? fileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileName': ?fileName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
    );
  }
}
