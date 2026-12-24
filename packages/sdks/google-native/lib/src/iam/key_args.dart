// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_key_algorithm.dart';
import 'key_private_key_type.dart';

/// {@template pulumi_iam_v1_key_args_doc}
/// The set of arguments for Key.
/// {@endtemplate}
/// {@macro pulumi_iam_v1_key_args_doc}
class const KeyArgs({
  /// Which type of key and algorithm to use for the key. The default is currently a 2K RSA key. However this may change in the future.
  final pulumi.Input<KeyKeyAlgorithm?>? keyAlgorithm,

  /// The output format of the private key. The default value is `TYPE_GOOGLE_CREDENTIALS_FILE`, which is the Google Credentials File format.
  final pulumi.Input<KeyPrivateKeyType?>? privateKeyType,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> serviceAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyAlgorithm':
          ?pulumi.Input.mapOptionalInputValue<KeyKeyAlgorithm, String>(
            keyAlgorithm,
            (value) => value.wireValue,
          ),
      'privateKeyType':
          ?pulumi.Input.mapOptionalInputValue<KeyPrivateKeyType, String>(
            privateKeyType,
            (value) => value.wireValue,
          ),
      'project': ?project,
      'serviceAccountId': serviceAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyAlgorithm: pulumi.decodeEnumOptionalInput(
        map['keyAlgorithm'],
        KeyKeyAlgorithm.fromValue,
      ),
      privateKeyType: pulumi.decodeEnumOptionalInput(
        map['privateKeyType'],
        KeyPrivateKeyType.fromValue,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAccountId: pulumi.decodeInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
