// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Secret provides a reference to entries in Secret Manager.
class const SecretResponse({
  /// The resource name of the secret version in the format, format as: `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<String> secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretVersion': secretVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretVersion: pulumi.decodeInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
