// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application Gateway global configuration.
class const ApplicationGatewayGlobalConfigurationResponse({
  /// Enable request buffering.
  final pulumi.Input<bool?>? enableRequestBuffering,

  /// Enable response buffering.
  final pulumi.Input<bool?>? enableResponseBuffering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableRequestBuffering': ?enableRequestBuffering,
      'enableResponseBuffering': ?enableResponseBuffering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableRequestBuffering: pulumi.decodeOptionalInput(
        map['enableRequestBuffering'],
        pulumi.decodeBool,
      ),
      enableResponseBuffering: pulumi.decodeOptionalInput(
        map['enableResponseBuffering'],
        pulumi.decodeBool,
      ),
    );
  }
}
