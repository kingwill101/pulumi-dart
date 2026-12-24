// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Pairs a secret environment variable with a SecretVersion in Secret Manager.
class const SecretManagerSecretResponse({
  /// Environment variable name to associate with the secret. Secret environment variables must be unique across all of a build's secrets, and must be used by at least one build step.
  required final pulumi.Input<String> env,

  /// Resource name of the SecretVersion. In format: projects/*/secrets/*/versions/*
  required final pulumi.Input<String> versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'env': env, 'versionName': versionName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      env: pulumi.decodeInput(map['env'], pulumi.decodeString),
      versionName: pulumi.decodeInput(map['versionName'], pulumi.decodeString),
    );
  }
}
