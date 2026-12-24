// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for secrets stored in Google Secret Manager.
class const SecretManagerSourceResponse({
  /// The name of the Secret Version containing the encryption key in the following format: `projects/{project}/secrets/{secret_id}/versions/{version_number}` Note that only numbered versions are supported. Aliases like "latest" are not supported.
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
