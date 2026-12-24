// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_service_git_property_response.dart';

/// The settings of Application Configuration Service.
class const ConfigurationServiceSettingsResponse({
  /// Property of git environment.
  final pulumi.Input<ConfigurationServiceGitPropertyResponse?>? gitProperty,

  /// How often (in seconds) to check repository updates. Minimum value is 0.
  final pulumi.Input<int?>? refreshIntervalInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitProperty':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationServiceGitPropertyResponse,
            Map<String, dynamic>
          >(gitProperty, (value) => value.toMap()),
      'refreshIntervalInSeconds': ?refreshIntervalInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitProperty: pulumi.decodeOptionalObjectInput(
        map['gitProperty'],
        ConfigurationServiceGitPropertyResponse.fromMap,
      ),
      refreshIntervalInSeconds: pulumi.decodeOptionalInput(
        map['refreshIntervalInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
