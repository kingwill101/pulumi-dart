// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// If provided, i18n rewrites are enabled.
class const I18nConfigResponse({
  /// The user-supplied path where country and language specific content will be looked for within the public directory.
  required final pulumi.Input<String> root,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'root': root};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(root: pulumi.decodeInput(map['root'], pulumi.decodeString));
  }
}
