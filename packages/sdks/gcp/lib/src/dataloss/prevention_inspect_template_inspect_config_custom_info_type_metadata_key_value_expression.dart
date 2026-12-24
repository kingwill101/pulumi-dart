// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionInspectTemplateInspectConfigCustomInfoTypeMetadataKeyValueExpression({
  /// The regular expression for the key.
  required final pulumi.Input<String> keyRegex,

  /// The regular expression for the value.
  required final pulumi.Input<String> valueRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyRegex': keyRegex, 'valueRegex': valueRegex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyRegex: pulumi.decodeInput(map['keyRegex'], pulumi.decodeString),
      valueRegex: pulumi.decodeInput(map['valueRegex'], pulumi.decodeString),
    );
  }
}
