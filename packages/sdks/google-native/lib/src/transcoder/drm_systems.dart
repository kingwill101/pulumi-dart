// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines configuration for DRM systems in use.
class const DrmSystems({
  /// Clearkey configuration.
  final pulumi.Input<Map<String, dynamic>?>? clearkey,

  /// Fairplay configuration.
  final pulumi.Input<Map<String, dynamic>?>? fairplay,

  /// Playready configuration.
  final pulumi.Input<Map<String, dynamic>?>? playready,

  /// Widevine configuration.
  final pulumi.Input<Map<String, dynamic>?>? widevine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clearkey': ?clearkey,
      'fairplay': ?fairplay,
      'playready': ?playready,
      'widevine': ?widevine,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clearkey: pulumi.decodeOptionalInput(
        map['clearkey'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      fairplay: pulumi.decodeOptionalInput(
        map['fairplay'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      playready: pulumi.decodeOptionalInput(
        map['playready'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      widevine: pulumi.decodeOptionalInput(
        map['widevine'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
