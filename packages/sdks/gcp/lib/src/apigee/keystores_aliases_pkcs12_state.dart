// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keystores_aliases_pkcs12_certs_info.dart';

/// Input properties used for looking up and filtering KeystoresAliasesPkcs12 resources.
class const KeystoresAliasesPkcs12State({
  /// Alias Name
  final pulumi.Input<String?>? alias,

  /// Chain of certificates under this alias.
  /// Structure is documented below.
  final pulumi.Input<List<KeystoresAliasesPkcs12CertsInfo>?>? certsInfos,

  /// (Optional) Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  ///
  /// - - -
  final pulumi.Input<String?>? deletionPolicy,

  /// Environment associated with the alias
  final pulumi.Input<String?>? environment,

  /// PKCS12 file content
  final pulumi.Input<String?>? file,

  /// Hash of the pkcs file
  final pulumi.Input<String?>? filehash,

  /// Keystore Name
  final pulumi.Input<String?>? keystore,

  /// Organization ID associated with the alias, without organization/ prefix
  final pulumi.Input<String?>? orgId,

  /// Password for the PKCS12 file if it's encrypted
  final pulumi.Input<String?>? password,

  /// Optional.Type of Alias
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'certsInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeystoresAliasesPkcs12CertsInfo>,
            List<Map<String, dynamic>>
          >(
            certsInfos,
            (value) =>
                pulumi.Input.encodeList<
                  KeystoresAliasesPkcs12CertsInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'environment': ?environment,
      'file': ?file,
      'filehash': ?filehash,
      'keystore': ?keystore,
      'orgId': ?orgId,
      'password': ?password,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      certsInfos: pulumi.decodeOptionalInput(
        map['certsInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          KeystoresAliasesPkcs12CertsInfo.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      filehash: pulumi.decodeOptionalInput(
        map['filehash'],
        pulumi.decodeString,
      ),
      keystore: pulumi.decodeOptionalInput(
        map['keystore'],
        pulumi.decodeString,
      ),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
