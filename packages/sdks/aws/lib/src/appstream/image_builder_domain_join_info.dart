// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageBuilderDomainJoinInfo({
  /// Fully qualified name of the directory (for example, corp.example.com).
  final pulumi.Input<String?>? directoryName,

  /// Distinguished name of the organizational unit for computer accounts.
  final pulumi.Input<String?>? organizationalUnitDistinguishedName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryName': ?directoryName,
      'organizationalUnitDistinguishedName':
          ?organizationalUnitDistinguishedName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryName: pulumi.decodeOptionalInput(
        map['directoryName'],
        pulumi.decodeString,
      ),
      organizationalUnitDistinguishedName: pulumi.decodeOptionalInput(
        map['organizationalUnitDistinguishedName'],
        pulumi.decodeString,
      ),
    );
  }
}
