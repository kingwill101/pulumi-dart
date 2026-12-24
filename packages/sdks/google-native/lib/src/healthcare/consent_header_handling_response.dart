// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// How the server handles the consent header.
class const ConsentHeaderHandlingResponse({
  /// Optional. Specifies the default server behavior when the header is empty. If not specified, the `ScopeProfile.PERMIT_EMPTY_SCOPE` option is used.
  required final pulumi.Input<String> profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profile': profile};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profile: pulumi.decodeInput(map['profile'], pulumi.decodeString),
    );
  }
}
