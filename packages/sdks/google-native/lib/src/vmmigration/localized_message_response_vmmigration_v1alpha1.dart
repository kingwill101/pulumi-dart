// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides a localized error message that is safe to return to the user which can be attached to an RPC error.
class const LocalizedMessageResponseVmmigrationV1alpha1({
  /// The locale used following the specification defined at https://www.rfc-editor.org/rfc/bcp/bcp47.txt. Examples are: "en-US", "fr-CH", "es-MX"
  required final pulumi.Input<String> locale,

  /// The localized error message in the above locale.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locale': locale, 'message': message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locale: pulumi.decodeInput(map['locale'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
