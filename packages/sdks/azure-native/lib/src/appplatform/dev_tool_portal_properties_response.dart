// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_tool_portal_component_response.dart';
import 'dev_tool_portal_feature_settings_response.dart';
import 'dev_tool_portal_sso_properties_response.dart';

/// Dev Tool Portal properties payload
class DevToolPortalPropertiesResponse {
  /// Collection of components belong to Dev Tool Portal.
  final pulumi.Input<List<DevToolPortalComponentResponse>> components;

  /// Settings for Dev Tool Portal
  final pulumi.Input<DevToolPortalFeatureSettingsResponse?>? features;

  /// State of the Dev Tool Portal.
  final pulumi.Input<String> provisioningState;

  /// Indicates whether the resource exposes public endpoint
  final pulumi.Input<bool?>? public;

  /// Single sign-on related configuration
  final pulumi.Input<DevToolPortalSsoPropertiesResponse?>? ssoProperties;

  /// URL of the resource, exposed when 'public' is true.
  final pulumi.Input<String> url;

  /// Creates a new [DevToolPortalPropertiesResponse].
  /// [components] Collection of components belong to Dev Tool Portal.
  /// [features] Settings for Dev Tool Portal
  /// [provisioningState] State of the Dev Tool Portal.
  /// [public] Indicates whether the resource exposes public endpoint
  /// [ssoProperties] Single sign-on related configuration
  /// [url] URL of the resource, exposed when 'public' is true.
  new({
    required this.components,
    this.features,
    required this.provisioningState,
    pulumi.Input<bool?>? public,
    this.ssoProperties,
    required this.url,
  }) : public = public ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'components':
          pulumi.Input.mapInputValue<
            List<DevToolPortalComponentResponse>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  DevToolPortalComponentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            DevToolPortalFeatureSettingsResponse,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'public': ?public,
      'ssoProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DevToolPortalSsoPropertiesResponse,
            Map<String, dynamic>
          >(ssoProperties, (value) => value.toMap()),
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          DevToolPortalComponentResponse.fromMap,
        ),
      ),
      features: pulumi.decodeOptionalObjectInput(
        map['features'],
        DevToolPortalFeatureSettingsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      public: pulumi.decodeOptionalInput(map['public'], pulumi.decodeBool),
      ssoProperties: pulumi.decodeOptionalObjectInput(
        map['ssoProperties'],
        DevToolPortalSsoPropertiesResponse.fromMap,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
