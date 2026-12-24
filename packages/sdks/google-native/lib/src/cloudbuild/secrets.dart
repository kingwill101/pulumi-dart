// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inline_secret.dart';
import 'secret_manager_secret.dart';

/// Secrets and secret environment variables.
class const Secrets({
  /// Secrets encrypted with KMS key and the associated secret environment variable.
  final pulumi.Input<List<InlineSecret>?>? inline,

  /// Secrets in Secret Manager and associated secret environment variable.
  final pulumi.Input<List<SecretManagerSecret>?>? secretManager,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inline':
          ?pulumi.Input.mapOptionalInputValue<
            List<InlineSecret>,
            List<Map<String, dynamic>>
          >(
            inline,
            (value) =>
                pulumi.Input.encodeList<InlineSecret, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'secretManager':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecretManagerSecret>,
            List<Map<String, dynamic>>
          >(
            secretManager,
            (value) =>
                pulumi.Input.encodeList<
                  SecretManagerSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inline: pulumi.decodeOptionalInput(
        map['inline'],
        (value) => pulumi.decodeObjectList(value, InlineSecret.fromMap),
      ),
      secretManager: pulumi.decodeOptionalInput(
        map['secretManager'],
        (value) => pulumi.decodeObjectList(value, SecretManagerSecret.fromMap),
      ),
    );
  }
}
