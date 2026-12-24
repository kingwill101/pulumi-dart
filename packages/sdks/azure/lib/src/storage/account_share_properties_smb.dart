// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountSharePropertiesSmb({
  /// A set of SMB authentication methods. Possible values are `NTLMv2`, and `Kerberos`.
  final pulumi.Input<List<String>?>? authenticationTypes,

  /// A set of SMB channel encryption. Possible values are `AES-128-CCM`, `AES-128-GCM`, and `AES-256-GCM`.
  final pulumi.Input<List<String>?>? channelEncryptionTypes,

  /// A set of Kerberos ticket encryption. Possible values are `RC4-HMAC`, and `AES-256`.
  final pulumi.Input<List<String>?>? kerberosTicketEncryptionTypes,

  /// Indicates whether multichannel is enabled. Defaults to `false`. This is only supported on Premium storage accounts.
  final pulumi.Input<bool?>? multichannelEnabled,

  /// A set of SMB protocol versions. Possible values are `SMB2.1`, `SMB3.0`, and `SMB3.1.1`.
  final pulumi.Input<List<String>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationTypes': ?authenticationTypes,
      'channelEncryptionTypes': ?channelEncryptionTypes,
      'kerberosTicketEncryptionTypes': ?kerberosTicketEncryptionTypes,
      'multichannelEnabled': ?multichannelEnabled,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationTypes: pulumi.decodeOptionalInput(
        map['authenticationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      channelEncryptionTypes: pulumi.decodeOptionalInput(
        map['channelEncryptionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kerberosTicketEncryptionTypes: pulumi.decodeOptionalInput(
        map['kerberosTicketEncryptionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      multichannelEnabled: pulumi.decodeOptionalInput(
        map['multichannelEnabled'],
        pulumi.decodeBool,
      ),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
