// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secret_secret.dart';

/// {@template pulumi_kms_get_secret_get_secret_args_doc}
/// Arguments for getSecret.
/// {@endtemplate}
/// {@macro pulumi_kms_get_secret_get_secret_args_doc}
class const GetSecretArgs({
  final pulumi.Input<String?>? region,
  required final pulumi.Input<List<GetSecretSecret>> secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'secrets':
          pulumi.Input.mapInputValue<
            List<GetSecretSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<GetSecretSecret, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secrets: pulumi.decodeInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, GetSecretSecret.fromMap),
      ),
    );
  }
}
