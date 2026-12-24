// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multichannel_response.dart';

/// Setting for SMB protocol
class const SmbSettingResponse({
  /// SMB authentication methods supported by server. Valid values are NTLMv2, Kerberos. Should be passed as a string with delimiter ';'.
  final pulumi.Input<String?>? authenticationMethods,

  /// SMB channel encryption supported by server. Valid values are AES-128-CCM, AES-128-GCM, AES-256-GCM. Should be passed as a string with delimiter ';'.
  final pulumi.Input<String?>? channelEncryption,

  /// Kerberos ticket encryption supported by server. Valid values are RC4-HMAC, AES-256. Should be passed as a string with delimiter ';'
  final pulumi.Input<String?>? kerberosTicketEncryption,

  /// Multichannel setting. Applies to Premium FileStorage only.
  final pulumi.Input<MultichannelResponse?>? multichannel,

  /// SMB protocol versions supported by server. Valid values are SMB2.1, SMB3.0, SMB3.1.1. Should be passed as a string with delimiter ';'.
  final pulumi.Input<String?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMethods': ?authenticationMethods,
      'channelEncryption': ?channelEncryption,
      'kerberosTicketEncryption': ?kerberosTicketEncryption,
      'multichannel':
          ?pulumi.Input.mapOptionalInputValue<
            MultichannelResponse,
            Map<String, dynamic>
          >(multichannel, (value) => value.toMap()),
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMethods: pulumi.decodeOptionalInput(
        map['authenticationMethods'],
        pulumi.decodeString,
      ),
      channelEncryption: pulumi.decodeOptionalInput(
        map['channelEncryption'],
        pulumi.decodeString,
      ),
      kerberosTicketEncryption: pulumi.decodeOptionalInput(
        map['kerberosTicketEncryption'],
        pulumi.decodeString,
      ),
      multichannel: pulumi.decodeOptionalObjectInput(
        map['multichannel'],
        MultichannelResponse.fromMap,
      ),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        pulumi.decodeString,
      ),
    );
  }
}
