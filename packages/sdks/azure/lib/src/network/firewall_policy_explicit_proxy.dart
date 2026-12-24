// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyExplicitProxy({
  /// Whether the pac file port and url need to be provided.
  final pulumi.Input<bool?>? enablePacFile,

  /// Whether the explicit proxy is enabled for this Firewall Policy.
  final pulumi.Input<bool?>? enabled,

  /// The port number for explicit http protocol.
  final pulumi.Input<int?>? httpPort,

  /// The port number for explicit proxy https protocol.
  final pulumi.Input<int?>? httpsPort,

  /// Specifies a SAS URL for PAC file.
  final pulumi.Input<String?>? pacFile,

  /// Specifies a port number for firewall to serve PAC file.
  final pulumi.Input<int?>? pacFilePort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePacFile': ?enablePacFile,
      'enabled': ?enabled,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'pacFile': ?pacFile,
      'pacFilePort': ?pacFilePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePacFile: pulumi.decodeOptionalInput(
        map['enablePacFile'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptionalInput(map['httpsPort'], pulumi.decodeInt),
      pacFile: pulumi.decodeOptionalInput(map['pacFile'], pulumi.decodeString),
      pacFilePort: pulumi.decodeOptionalInput(
        map['pacFilePort'],
        pulumi.decodeInt,
      ),
    );
  }
}
