// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keystores_aliases_key_cert_file_certs_info.dart';
import 'keystores_aliases_key_cert_file_timeouts.dart';

/// Input properties used for looking up and filtering KeystoresAliasesKeyCertFile resources.
class const KeystoresAliasesKeyCertFileState({
  /// Alias Name
  final pulumi.Input<String?>? alias,

  /// Cert content
  ///
  ///
  /// - - -
  final pulumi.Input<String?>? cert,

  /// Chain of certificates under this alias.
  /// Structure is documented below.
  final pulumi.Input<List<KeystoresAliasesKeyCertFileCertsInfo>?>? certsInfos,

  /// Environment associated with the alias
  final pulumi.Input<String?>? environment,

  /// Private Key content, omit if uploading to truststore
  final pulumi.Input<String?>? key,

  /// Keystore Name
  final pulumi.Input<String?>? keystore,

  /// Organization ID associated with the alias, without organization/ prefix
  final pulumi.Input<String?>? orgId,

  /// Password for the Private Key if it's encrypted
  final pulumi.Input<String?>? password,
  final pulumi.Input<KeystoresAliasesKeyCertFileTimeouts?>? timeouts,

  /// Optional.Type of Alias
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'cert': ?cert,
      'certsInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeystoresAliasesKeyCertFileCertsInfo>,
            List<Map<String, dynamic>>
          >(
            certsInfos,
            (value) =>
                pulumi.Input.encodeList<
                  KeystoresAliasesKeyCertFileCertsInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment': ?environment,
      'key': ?key,
      'keystore': ?keystore,
      'orgId': ?orgId,
      'password': ?password,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            KeystoresAliasesKeyCertFileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      cert: pulumi.decodeOptionalInput(map['cert'], pulumi.decodeString),
      certsInfos: pulumi.decodeOptionalInput(
        map['certsInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          KeystoresAliasesKeyCertFileCertsInfo.fromMap,
        ),
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      keystore: pulumi.decodeOptionalInput(
        map['keystore'],
        pulumi.decodeString,
      ),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        KeystoresAliasesKeyCertFileTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
