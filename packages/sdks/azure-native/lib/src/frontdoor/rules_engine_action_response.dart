import 'package:pulumi/pulumi.dart' as pulumi;

import 'forwarding_configuration_response.dart';
import 'header_action_response.dart';
import 'redirect_configuration_response.dart';

/// One or more actions that will execute, modifying the request and/or response.
class const RulesEngineActionResponse({
  /// A list of header actions to apply from the request from AFD to the origin.
  final pulumi.Input<List<HeaderActionResponse>?>? requestHeaderActions,

  /// A list of header actions to apply from the response from AFD to the client.
  final pulumi.Input<List<HeaderActionResponse>?>? responseHeaderActions,

  /// Override the route configuration.
  final pulumi.Input<dynamic>? routeConfigurationOverride,
}) {
  /// Typed view of [routeConfigurationOverride].
  pulumi.Output<RulesEngineActionResponseRouteConfigurationOverrideUnion?>?
  get routeConfigurationOverrideValue => switch (routeConfigurationOverride) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        RulesEngineActionResponseRouteConfigurationOverrideUnion?
      >(
        input,
        (value) => value == null
            ? null
            : RulesEngineActionResponseRouteConfigurationOverrideUnion.fromValue(
                value,
              ),
      ),
  };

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

/// Typed variants selected by the 'odataType' wire property.
sealed class RulesEngineActionResponseRouteConfigurationOverrideUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RulesEngineActionResponseRouteConfigurationOverrideUnion item => item,
    ForwardingConfigurationResponse item =>
      RulesEngineActionResponseRouteConfigurationOverrideUnionAsForwardingConfigurationResponse(
        item,
      ),
    RedirectConfigurationResponse item =>
      RulesEngineActionResponseRouteConfigurationOverrideUnionAsRedirectConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RulesEngineActionResponseRouteConfigurationOverrideUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RulesEngineActionResponseRouteConfigurationOverrideUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['odataType']) {
    '#Microsoft.Azure.FrontDoor.Models.FrontdoorForwardingConfiguration' =>
      RulesEngineActionResponseRouteConfigurationOverrideUnionAsForwardingConfigurationResponse(
        ForwardingConfigurationResponse.fromMap(map),
      ),
    '#Microsoft.Azure.FrontDoor.Models.FrontdoorRedirectConfiguration' =>
      RulesEngineActionResponseRouteConfigurationOverrideUnionAsRedirectConfigurationResponse(
        RedirectConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RulesEngineActionResponseRouteConfigurationOverrideUnion discriminator',
    ),
  };
}

final class const RulesEngineActionResponseRouteConfigurationOverrideUnionAsForwardingConfigurationResponse(
  final ForwardingConfigurationResponse value,
) extends RulesEngineActionResponseRouteConfigurationOverrideUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType':
        '#Microsoft.Azure.FrontDoor.Models.FrontdoorForwardingConfiguration',
    ...value.toMap(),
  };
}

final class const RulesEngineActionResponseRouteConfigurationOverrideUnionAsRedirectConfigurationResponse(
  final RedirectConfigurationResponse value,
) extends RulesEngineActionResponseRouteConfigurationOverrideUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType':
        '#Microsoft.Azure.FrontDoor.Models.FrontdoorRedirectConfiguration',
    ...value.toMap(),
  };
}
