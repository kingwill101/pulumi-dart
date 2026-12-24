// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Explicit Proxy Settings in Firewall Policy.
class const ExplicitProxyResponse({
  /// When set to true, explicit proxy mode is enabled.
  final pulumi.Input<bool?>? enableExplicitProxy,

  /// When set to true, pac file port and url needs to be provided.
  final pulumi.Input<bool?>? enablePacFile,

  /// Port number for explicit proxy http protocol, cannot be greater than 64000.
  final pulumi.Input<int?>? httpPort,

  /// Port number for explicit proxy https protocol, cannot be greater than 64000.
  final pulumi.Input<int?>? httpsPort,

  /// SAS URL for PAC file.
  final pulumi.Input<String?>? pacFile,

  /// Port number for firewall to serve PAC file.
  final pulumi.Input<int?>? pacFilePort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableExplicitProxy': ?enableExplicitProxy,
      'enablePacFile': ?enablePacFile,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'pacFile': ?pacFile,
      'pacFilePort': ?pacFilePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableExplicitProxy: pulumi.decodeOptionalInput(
        map['enableExplicitProxy'],
        pulumi.decodeBool,
      ),
      enablePacFile: pulumi.decodeOptionalInput(
        map['enablePacFile'],
        pulumi.decodeBool,
      ),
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
