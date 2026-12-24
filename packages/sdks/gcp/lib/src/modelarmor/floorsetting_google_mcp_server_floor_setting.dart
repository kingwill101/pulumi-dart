// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FloorsettingGoogleMcpServerFloorSetting({
  /// If true, log Model Armor filter results to Cloud Logging.
  final pulumi.Input<bool?>? enableCloudLogging,

  /// If true, Model Armor filters will be run in inspect and block mode.
  /// Requests that trip Model Armor filters will be blocked.
  final pulumi.Input<bool?>? inspectAndBlock,

  /// If true, Model Armor filters will be run in inspect only mode. No action
  /// will be taken on the request.
  final pulumi.Input<bool?>? inspectOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableCloudLogging': ?enableCloudLogging,
      'inspectAndBlock': ?inspectAndBlock,
      'inspectOnly': ?inspectOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableCloudLogging: pulumi.decodeOptionalInput(
        map['enableCloudLogging'],
        pulumi.decodeBool,
      ),
      inspectAndBlock: pulumi.decodeOptionalInput(
        map['inspectAndBlock'],
        pulumi.decodeBool,
      ),
      inspectOnly: pulumi.decodeOptionalInput(
        map['inspectOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
