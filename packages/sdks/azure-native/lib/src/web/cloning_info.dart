// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information needed for cloning operation.
class const CloningInfo({
  /// Application setting overrides for cloned app. If specified, these settings override the settings cloned
  /// from source app. Otherwise, application settings from source app are retained.
  final pulumi.Input<Map<String, String>?>? appSettingsOverrides,

  /// &lt;code&gt;true&lt;/code&gt; to clone custom hostnames from source app; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? cloneCustomHostNames,

  /// &lt;code&gt;true&lt;/code&gt; to clone source control from source app; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? cloneSourceControl,

  /// &lt;code&gt;true&lt;/code&gt; to configure load balancing for source and destination app.
  final pulumi.Input<bool?>? configureLoadBalancing,

  /// Correlation ID of cloning operation. This ID ties multiple cloning operations
  /// together to use the same snapshot.
  final pulumi.Input<String?>? correlationId,

  /// App Service Environment.
  final pulumi.Input<String?>? hostingEnvironment,

  /// &lt;code&gt;true&lt;/code&gt; to overwrite destination app; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? overwrite,

  /// ARM resource ID of the source app. App resource ID is of the form
  /// /subscriptions/{subId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Web/sites/{siteName} for production slots and
  /// /subscriptions/{subId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Web/sites/{siteName}/slots/{slotName} for other slots.
  required final pulumi.Input<String> sourceWebAppId,

  /// Location of source app ex: West US or North Europe
  final pulumi.Input<String?>? sourceWebAppLocation,

  /// ARM resource ID of the Traffic Manager profile to use, if it exists. Traffic Manager resource ID is of the form
  /// /subscriptions/{subId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/trafficManagerProfiles/{profileName}.
  final pulumi.Input<String?>? trafficManagerProfileId,

  /// Name of Traffic Manager profile to create. This is only needed if Traffic Manager profile does not already exist.
  final pulumi.Input<String?>? trafficManagerProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSettingsOverrides': ?appSettingsOverrides,
      'cloneCustomHostNames': ?cloneCustomHostNames,
      'cloneSourceControl': ?cloneSourceControl,
      'configureLoadBalancing': ?configureLoadBalancing,
      'correlationId': ?correlationId,
      'hostingEnvironment': ?hostingEnvironment,
      'overwrite': ?overwrite,
      'sourceWebAppId': sourceWebAppId,
      'sourceWebAppLocation': ?sourceWebAppLocation,
      'trafficManagerProfileId': ?trafficManagerProfileId,
      'trafficManagerProfileName': ?trafficManagerProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSettingsOverrides: pulumi.decodeOptionalInput(
        map['appSettingsOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cloneCustomHostNames: pulumi.decodeOptionalInput(
        map['cloneCustomHostNames'],
        pulumi.decodeBool,
      ),
      cloneSourceControl: pulumi.decodeOptionalInput(
        map['cloneSourceControl'],
        pulumi.decodeBool,
      ),
      configureLoadBalancing: pulumi.decodeOptionalInput(
        map['configureLoadBalancing'],
        pulumi.decodeBool,
      ),
      correlationId: pulumi.decodeOptionalInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      hostingEnvironment: pulumi.decodeOptionalInput(
        map['hostingEnvironment'],
        pulumi.decodeString,
      ),
      overwrite: pulumi.decodeOptionalInput(
        map['overwrite'],
        pulumi.decodeBool,
      ),
      sourceWebAppId: pulumi.decodeInput(
        map['sourceWebAppId'],
        pulumi.decodeString,
      ),
      sourceWebAppLocation: pulumi.decodeOptionalInput(
        map['sourceWebAppLocation'],
        pulumi.decodeString,
      ),
      trafficManagerProfileId: pulumi.decodeOptionalInput(
        map['trafficManagerProfileId'],
        pulumi.decodeString,
      ),
      trafficManagerProfileName: pulumi.decodeOptionalInput(
        map['trafficManagerProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
