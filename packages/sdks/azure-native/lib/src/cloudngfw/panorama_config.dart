// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Panorama Config
class const PanoramaConfig({
  /// Base64 encoded string representing Panorama parameters to be used by Firewall to connect to Panorama. This string is generated via azure plugin in Panorama
  required final pulumi.Input<String> configString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configString': configString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configString: pulumi.decodeInput(
        map['configString'],
        pulumi.decodeString,
      ),
    );
  }
}
