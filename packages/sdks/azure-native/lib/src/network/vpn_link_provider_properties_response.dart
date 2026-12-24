// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// List of properties of a link provider.
class const VpnLinkProviderPropertiesResponse({
  /// Name of the link provider.
  final pulumi.Input<String?>? linkProviderName,

  /// Link speed.
  final pulumi.Input<int?>? linkSpeedInMbps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkProviderName': ?linkProviderName,
      'linkSpeedInMbps': ?linkSpeedInMbps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkProviderName: pulumi.decodeOptionalInput(
        map['linkProviderName'],
        pulumi.decodeString,
      ),
      linkSpeedInMbps: pulumi.decodeOptionalInput(
        map['linkSpeedInMbps'],
        pulumi.decodeInt,
      ),
    );
  }
}
