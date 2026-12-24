// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventTargetInputTransformer({
  /// Key value pairs specified in the form of JSONPath (for example, time = $.time)
  /// * You can have as many as 100 key-value pairs.
  /// * You must use JSON dot notation, not bracket notation.
  /// * The keys can't start with "AWS".
  final pulumi.Input<Map<String, String>?>? inputPaths,

  /// Template to customize data sent to the target. Must be valid JSON. To send a string value, the string value must include double quotes.
  required final pulumi.Input<String> inputTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputPaths': ?inputPaths,
      'inputTemplate': inputTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputPaths: pulumi.decodeOptionalInput(
        map['inputPaths'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      inputTemplate: pulumi.decodeInput(
        map['inputTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
