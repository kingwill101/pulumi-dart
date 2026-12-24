// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The binding to a JavaScript function.
class const JavaScriptFunctionBindingResponse({
  /// The JavaScript code containing a single function definition. For example: 'function (x, y) { return x + y; }'
  final pulumi.Input<String?>? script,

  /// Indicates the function binding type.
  /// Expected value is 'Microsoft.StreamAnalytics/JavascriptUdf'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'script': ?script, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
