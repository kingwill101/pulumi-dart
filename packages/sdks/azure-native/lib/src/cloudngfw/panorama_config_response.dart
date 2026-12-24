// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Panorama Config
class const PanoramaConfigResponse({
  /// Panorama Collector Group to join - (Once configured we can not edit the value)
  required final pulumi.Input<String> cgName,

  /// Base64 encoded string representing Panorama parameters to be used by Firewall to connect to Panorama. This string is generated via azure plugin in Panorama
  required final pulumi.Input<String> configString,

  /// Panorama Device Group to join
  required final pulumi.Input<String> dgName,

  /// Resource name(may be unique) for PN admin
  required final pulumi.Input<String> hostName,

  /// Primary Panorama Server IP address value in dotted format for IPv4
  required final pulumi.Input<String> panoramaServer,

  /// Secondary Panorama Server IP address value in dotted format for IPv4
  required final pulumi.Input<String> panoramaServer2,

  /// Panorama Template Stack to join - (Once configured we can not edit the value)
  required final pulumi.Input<String> tplName,

  /// VM auth key for panorama connectivity
  required final pulumi.Input<String> vmAuthKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cgName': cgName,
      'configString': configString,
      'dgName': dgName,
      'hostName': hostName,
      'panoramaServer': panoramaServer,
      'panoramaServer2': panoramaServer2,
      'tplName': tplName,
      'vmAuthKey': vmAuthKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cgName: pulumi.decodeInput(map['cgName'], pulumi.decodeString),
      configString: pulumi.decodeInput(
        map['configString'],
        pulumi.decodeString,
      ),
      dgName: pulumi.decodeInput(map['dgName'], pulumi.decodeString),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      panoramaServer: pulumi.decodeInput(
        map['panoramaServer'],
        pulumi.decodeString,
      ),
      panoramaServer2: pulumi.decodeInput(
        map['panoramaServer2'],
        pulumi.decodeString,
      ),
      tplName: pulumi.decodeInput(map['tplName'], pulumi.decodeString),
      vmAuthKey: pulumi.decodeInput(map['vmAuthKey'], pulumi.decodeString),
    );
  }
}
