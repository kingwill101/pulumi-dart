// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'method_settings_settings.dart';

/// Input properties used for looking up and filtering MethodSettings resources.
class const MethodSettingsState({
  /// Method path defined as `{resource_path}/{http_method}` for an individual method override, or `*/*` for overriding all methods in the stage. Ensure to trim any leading forward slashes in the path (e.g., `trimprefix(aws_api_gateway_resource.example.path, "/")`).
  final pulumi.Input<String?>? methodPath,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the REST API
  final pulumi.Input<dynamic>? restApi,

  /// Settings block, see below.
  final pulumi.Input<MethodSettingsSettings?>? settings,

  /// Name of the stage
  final pulumi.Input<String?>? stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'methodPath': ?methodPath,
      'region': ?region,
      'restApi': ?restApi,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            MethodSettingsSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'stageName': ?stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methodPath: pulumi.decodeOptionalInput(
        map['methodPath'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeOptionalInput(map['restApi'], (value) => value),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        MethodSettingsSettings.fromMap,
      ),
      stageName: pulumi.decodeOptionalInput(
        map['stageName'],
        pulumi.decodeString,
      ),
    );
  }
}
