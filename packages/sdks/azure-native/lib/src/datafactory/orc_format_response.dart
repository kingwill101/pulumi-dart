// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data stored in Optimized Row Columnar (ORC) format.
class const OrcFormatResponse({
  /// Deserializer. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? deserializer,

  /// Serializer. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? serializer,

  /// Type of dataset storage format.
  /// Expected value is 'OrcFormat'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deserializer': ?deserializer,
      'serializer': ?serializer,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deserializer: pulumi.decodeOptionalInput(
        map['deserializer'],
        (value) => value,
      ),
      serializer: pulumi.decodeOptionalInput(
        map['serializer'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
