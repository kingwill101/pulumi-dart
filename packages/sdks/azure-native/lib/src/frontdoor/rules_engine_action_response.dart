// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_action_response.dart';

/// One or more actions that will execute, modifying the request and/or response.
class const RulesEngineActionResponse({
  /// A list of header actions to apply from the request from AFD to the origin.
  final pulumi.Input<List<HeaderActionResponse>?>? requestHeaderActions,

  /// A list of header actions to apply from the response from AFD to the client.
  final pulumi.Input<List<HeaderActionResponse>?>? responseHeaderActions,

  /// Override the route configuration.
  final pulumi.Input<dynamic>? routeConfigurationOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<HeaderActionResponse>,
            List<Map<String, dynamic>>
          >(
            requestHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  HeaderActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<HeaderActionResponse>,
            List<Map<String, dynamic>>
          >(
            responseHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  HeaderActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeConfigurationOverride': ?routeConfigurationOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeaderActions: pulumi.decodeOptionalInput(
        map['requestHeaderActions'],
        (value) => pulumi.decodeObjectList(value, HeaderActionResponse.fromMap),
      ),
      responseHeaderActions: pulumi.decodeOptionalInput(
        map['responseHeaderActions'],
        (value) => pulumi.decodeObjectList(value, HeaderActionResponse.fromMap),
      ),
      routeConfigurationOverride: pulumi.decodeOptionalInput(
        map['routeConfigurationOverride'],
        (value) => value,
      ),
    );
  }
}
