// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_server_git_property_response.dart';

/// The settings of config server.
class const ConfigServerSettingsResponse({
  /// Property of git environment.
  final pulumi.Input<ConfigServerGitPropertyResponse?>? gitProperty,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitProperty':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigServerGitPropertyResponse,
            Map<String, dynamic>
          >(gitProperty, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitProperty: pulumi.decodeOptionalObjectInput(
        map['gitProperty'],
        ConfigServerGitPropertyResponse.fromMap,
      ),
    );
  }
}
