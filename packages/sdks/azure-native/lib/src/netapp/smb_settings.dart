// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SMB settings for the cache
class const SmbSettings({
  /// Enables access-based enumeration share property for SMB Shares. Only applicable for SMB/DualProtocol volume
  final pulumi.Input<dynamic>? smbAccessBasedEnumeration,

  /// Enables encryption for in-flight smb3 data. Only applicable for SMB/DualProtocol cache.
  final pulumi.Input<dynamic>? smbEncryption,

  /// Enables non-browsable property for SMB Shares. Only applicable for SMB/DualProtocol volume
  final pulumi.Input<dynamic>? smbNonBrowsable,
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
        (value) => value,
      ),
      smbEncryption: pulumi.decodeOptionalInput(
        map['smbEncryption'],
        (value) => value,
      ),
      smbNonBrowsable: pulumi.decodeOptionalInput(
        map['smbNonBrowsable'],
        (value) => value,
      ),
    );
  }
}
