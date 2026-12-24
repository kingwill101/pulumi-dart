import 'package:pulumi/pulumi.dart' as pulumi;

import 'forwarding_configuration.dart';
import 'header_action.dart';
import 'redirect_configuration.dart';

/// One or more actions that will execute, modifying the request and/or response.
class const RulesEngineAction({
  /// A list of header actions to apply from the request from AFD to the origin.
  final pulumi.Input<List<HeaderAction>?>? requestHeaderActions,

  /// A list of header actions to apply from the response from AFD to the client.
  final pulumi.Input<List<HeaderAction>?>? responseHeaderActions,

  /// Override the route configuration.
  final pulumi.Input<dynamic>? routeConfigurationOverride,
}) {
  /// Typed view of [routeConfigurationOverride].
  pulumi.Output<RulesEngineActionRouteConfigurationOverrideUnion?>?
  get routeConfigurationOverrideValue => switch (routeConfigurationOverride) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<RulesEngineActionRouteConfigurationOverrideUnion?>(
            input,
            (value) => value == null
                ? null
                : RulesEngineActionRouteConfigurationOverrideUnion.fromValue(
                    value,
                  ),
          ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<HeaderAction>,
            List<Map<String, dynamic>>
          >(
            requestHeaderActions,
            (value) =>
                pulumi.Input.encodeList<HeaderAction, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'responseHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<HeaderAction>,
            List<Map<String, dynamic>>
          >(
            responseHeaderActions,
            (value) =>
                pulumi.Input.encodeList<HeaderAction, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'routeConfigurationOverride': ?routeConfigurationOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeaderActions: pulumi.decodeOptionalInput(
        map['requestHeaderActions'],
        (value) => pulumi.decodeObjectList(value, HeaderAction.fromMap),
      ),
      responseHeaderActions: pulumi.decodeOptionalInput(
        map['responseHeaderActions'],
        (value) => pulumi.decodeObjectList(value, HeaderAction.fromMap),
      ),
      routeConfigurationOverride: pulumi.decodeOptionalInput(
        map['routeConfigurationOverride'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'odataType' wire property.
sealed class RulesEngineActionRouteConfigurationOverrideUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RulesEngineActionRouteConfigurationOverrideUnion item => item,
    ForwardingConfiguration item =>
      RulesEngineActionRouteConfigurationOverrideUnionAsForwardingConfiguration(
        item,
      ),
    RedirectConfiguration item =>
      RulesEngineActionRouteConfigurationOverrideUnionAsRedirectConfiguration(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      RulesEngineActionRouteConfigurationOverrideUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RulesEngineActionRouteConfigurationOverrideUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['odataType']) {
    '#Microsoft.Azure.FrontDoor.Models.FrontdoorForwardingConfiguration' =>
      RulesEngineActionRouteConfigurationOverrideUnionAsForwardingConfiguration(
        ForwardingConfiguration.fromMap(map),
      ),
    '#Microsoft.Azure.FrontDoor.Models.FrontdoorRedirectConfiguration' =>
      RulesEngineActionRouteConfigurationOverrideUnionAsRedirectConfiguration(
        RedirectConfiguration.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown RulesEngineActionRouteConfigurationOverrideUnion discriminator',
    ),
  };
}

final class const RulesEngineActionRouteConfigurationOverrideUnionAsForwardingConfiguration(
  final ForwardingConfiguration value,
) extends RulesEngineActionRouteConfigurationOverrideUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType':
        '#Microsoft.Azure.FrontDoor.Models.FrontdoorForwardingConfiguration',
    ...value.toMap(),
  };
}

final class const RulesEngineActionRouteConfigurationOverrideUnionAsRedirectConfiguration(
  final RedirectConfiguration value,
) extends RulesEngineActionRouteConfigurationOverrideUnion {
  @override
  Map<String, dynamic> toMap() => {
    'odataType':
        '#Microsoft.Azure.FrontDoor.Models.FrontdoorRedirectConfiguration',
    ...value.toMap(),
  };
}
