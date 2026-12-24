// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies an account and how to log into it.
class const AccountResponse({
  /// An automatic google login account.
  required final pulumi.Input<Map<String, dynamic>> googleAuto,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'googleAuto': googleAuto};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleAuto: pulumi.decodeInput(
        map['googleAuto'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
