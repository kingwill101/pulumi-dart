// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for a particular default extension category.
class const DefaultExtensionDetailsResponse({
  /// Default extension category
  required final pulumi.Input<String> category,

  /// Consent time for extension category
  required final pulumi.Input<String> consentTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'category': category, 'consentTime': consentTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      consentTime: pulumi.decodeInput(map['consentTime'], pulumi.decodeString),
    );
  }
}
