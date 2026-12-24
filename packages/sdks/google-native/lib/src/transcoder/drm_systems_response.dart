// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines configuration for DRM systems in use.
class const DrmSystemsResponse({
  /// Clearkey configuration.
  required final pulumi.Input<Map<String, dynamic>> clearkey,

  /// Fairplay configuration.
  required final pulumi.Input<Map<String, dynamic>> fairplay,

  /// Playready configuration.
  required final pulumi.Input<Map<String, dynamic>> playready,

  /// Widevine configuration.
  required final pulumi.Input<Map<String, dynamic>> widevine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clearkey': clearkey,
      'fairplay': fairplay,
      'playready': playready,
      'widevine': widevine,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clearkey: pulumi.decodeInput(
        map['clearkey'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      fairplay: pulumi.decodeInput(
        map['fairplay'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      playready: pulumi.decodeInput(
        map['playready'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      widevine: pulumi.decodeInput(
        map['widevine'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
