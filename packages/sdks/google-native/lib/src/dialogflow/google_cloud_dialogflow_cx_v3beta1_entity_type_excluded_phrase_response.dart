// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An excluded entity phrase that should not be matched.
class const GoogleCloudDialogflowCxV3beta1EntityTypeExcludedPhraseResponse({
  /// The word or phrase to be excluded.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(value: pulumi.decodeInput(map['value'], pulumi.decodeString));
  }
}
