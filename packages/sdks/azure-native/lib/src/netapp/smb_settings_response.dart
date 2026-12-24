// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SMB settings for the cache
class const SmbSettingsResponse({
  /// Enables access-based enumeration share property for SMB Shares. Only applicable for SMB/DualProtocol volume
  final pulumi.Input<String?>? smbAccessBasedEnumeration,

  /// Enables encryption for in-flight smb3 data. Only applicable for SMB/DualProtocol cache.
  final pulumi.Input<String?>? smbEncryption,

  /// Enables non-browsable property for SMB Shares. Only applicable for SMB/DualProtocol volume
  final pulumi.Input<String?>? smbNonBrowsable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'smbAccessBasedEnumeration': ?smbAccessBasedEnumeration,
      'smbEncryption': ?smbEncryption,
      'smbNonBrowsable': ?smbNonBrowsable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      smbAccessBasedEnumeration: pulumi.decodeOptionalInput(
        map['smbAccessBasedEnumeration'],
        pulumi.decodeString,
      ),
      smbEncryption: pulumi.decodeOptionalInput(
        map['smbEncryption'],
        pulumi.decodeString,
      ),
      smbNonBrowsable: pulumi.decodeOptionalInput(
        map['smbNonBrowsable'],
        pulumi.decodeString,
      ),
    );
  }
}
