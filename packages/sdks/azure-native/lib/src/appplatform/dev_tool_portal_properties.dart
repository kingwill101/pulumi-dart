// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_tool_portal_feature_settings.dart';
import 'dev_tool_portal_sso_properties.dart';

/// Dev Tool Portal properties payload
class DevToolPortalProperties {
  /// Settings for Dev Tool Portal
  final pulumi.Input<DevToolPortalFeatureSettings?>? features;

  /// Indicates whether the resource exposes public endpoint
  final pulumi.Input<bool?>? public;

  /// Single sign-on related configuration
  final pulumi.Input<DevToolPortalSsoProperties?>? ssoProperties;

  /// Creates a new [DevToolPortalProperties].
  /// [features] Settings for Dev Tool Portal
  /// [public] Indicates whether the resource exposes public endpoint
  /// [ssoProperties] Single sign-on related configuration
  new({this.features, pulumi.Input<bool?>? public, this.ssoProperties})
    : public = public ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            DevToolPortalFeatureSettings,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'public': ?public,
      'ssoProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DevToolPortalSsoProperties,
            Map<String, dynamic>
          >(ssoProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      features: pulumi.decodeOptionalObjectInput(
        map['features'],
        DevToolPortalFeatureSettings.fromMap,
      ),
      public: pulumi.decodeOptionalInput(map['public'], pulumi.decodeBool),
      ssoProperties: pulumi.decodeOptionalObjectInput(
        map['ssoProperties'],
        DevToolPortalSsoProperties.fromMap,
      ),
    );
  }
}
