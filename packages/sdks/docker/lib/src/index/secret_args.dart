// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_label.dart';

/// {@template pulumi_index_secret_secret_args_doc}
/// The set of arguments for Secret.
/// {@endtemplate}
/// {@macro pulumi_index_secret_secret_args_doc}
class const SecretArgs({
  /// Base64-url-safe-encoded secret data
  required final pulumi.Input<String> data,

  /// User-defined key/value metadata
  final pulumi.Input<List<SecretLabel>?>? labels,

  /// User-defined name of the secret
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': data,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecretLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<SecretLabel, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, SecretLabel.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
