// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keystores_aliases_key_cert_file_timeouts.dart';

/// {@template pulumi_apigee_keystores_aliases_key_cert_file_keystores_aliases_key_cert_file_args_doc}
/// The set of arguments for KeystoresAliasesKeyCertFile.
/// {@endtemplate}
/// {@macro pulumi_apigee_keystores_aliases_key_cert_file_keystores_aliases_key_cert_file_args_doc}
class const KeystoresAliasesKeyCertFileArgs({
  /// Alias Name
  required final pulumi.Input<String> alias,

  /// Cert content
  ///
  ///
  /// - - -
  required final pulumi.Input<String> cert,

  /// Environment associated with the alias
  required final pulumi.Input<String> environment,

  /// Private Key content, omit if uploading to truststore
  final pulumi.Input<String?>? key,

  /// Keystore Name
  required final pulumi.Input<String> keystore,

  /// Organization ID associated with the alias, without organization/ prefix
  required final pulumi.Input<String> orgId,

  /// Password for the Private Key if it's encrypted
  final pulumi.Input<String?>? password,
  final pulumi.Input<KeystoresAliasesKeyCertFileTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'cert': cert,
      'environment': environment,
      'key': ?key,
      'keystore': keystore,
      'orgId': orgId,
      'password': ?password,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            KeystoresAliasesKeyCertFileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      cert: pulumi.decodeInput(map['cert'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      keystore: pulumi.decodeInput(map['keystore'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        KeystoresAliasesKeyCertFileTimeouts.fromMap,
      ),
    );
  }
}
