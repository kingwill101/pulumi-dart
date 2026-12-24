// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inline_secret_response.dart';
import 'secret_manager_secret_response.dart';

/// Secrets and secret environment variables.
class const SecretsResponse({
  /// Secrets encrypted with KMS key and the associated secret environment variable.
  required final pulumi.Input<List<InlineSecretResponse>> inline,

  /// Secrets in Secret Manager and associated secret environment variable.
  required final pulumi.Input<List<SecretManagerSecretResponse>> secretManager,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inline':
          pulumi.Input.mapInputValue<
            List<InlineSecretResponse>,
            List<Map<String, dynamic>>
          >(
            inline,
            (value) =>
                pulumi.Input.encodeList<
                  InlineSecretResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretManager':
          pulumi.Input.mapInputValue<
            List<SecretManagerSecretResponse>,
            List<Map<String, dynamic>>
          >(
            secretManager,
            (value) =>
                pulumi.Input.encodeList<
                  SecretManagerSecretResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inline: pulumi.decodeInput(
        map['inline'],
        (value) => pulumi.decodeObjectList(value, InlineSecretResponse.fromMap),
      ),
      secretManager: pulumi.decodeInput(
        map['secretManager'],
        (value) =>
            pulumi.decodeObjectList(value, SecretManagerSecretResponse.fromMap),
      ),
    );
  }
}
