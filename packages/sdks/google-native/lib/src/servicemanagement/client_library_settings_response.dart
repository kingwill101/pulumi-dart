// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cpp_settings_response.dart';
import 'dotnet_settings_response.dart';
import 'go_settings_response.dart';
import 'java_settings_response.dart';
import 'node_settings_response.dart';
import 'php_settings_response.dart';
import 'python_settings_response.dart';
import 'ruby_settings_response.dart';

/// Details about how and where to publish client libraries.
class const ClientLibrarySettingsResponse({
  /// Settings for C++ client libraries.
  required final pulumi.Input<CppSettingsResponse> cppSettings,

  /// Settings for .NET client libraries.
  required final pulumi.Input<DotnetSettingsResponse> dotnetSettings,

  /// Settings for Go client libraries.
  required final pulumi.Input<GoSettingsResponse> goSettings,

  /// Settings for legacy Java features, supported in the Service YAML.
  required final pulumi.Input<JavaSettingsResponse> javaSettings,

  /// Launch stage of this version of the API.
  required final pulumi.Input<String> launchStage,

  /// Settings for Node client libraries.
  required final pulumi.Input<NodeSettingsResponse> nodeSettings,

  /// Settings for PHP client libraries.
  required final pulumi.Input<PhpSettingsResponse> phpSettings,

  /// Settings for Python client libraries.
  required final pulumi.Input<PythonSettingsResponse> pythonSettings,

  /// When using transport=rest, the client request will encode enums as numbers rather than strings.
  required final pulumi.Input<bool> restNumericEnums,

  /// Settings for Ruby client libraries.
  required final pulumi.Input<RubySettingsResponse> rubySettings,

  /// Version of the API to apply these settings to. This is the full protobuf package for the API, ending in the version element. Examples: "google.cloud.speech.v1" and "google.spanner.admin.database.v1".
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cppSettings':
          pulumi.Input.mapInputValue<CppSettingsResponse, Map<String, dynamic>>(
            cppSettings,
            (value) => value.toMap(),
          ),
      'dotnetSettings':
          pulumi.Input.mapInputValue<
            DotnetSettingsResponse,
            Map<String, dynamic>
          >(dotnetSettings, (value) => value.toMap()),
      'goSettings':
          pulumi.Input.mapInputValue<GoSettingsResponse, Map<String, dynamic>>(
            goSettings,
            (value) => value.toMap(),
          ),
      'javaSettings':
          pulumi.Input.mapInputValue<
            JavaSettingsResponse,
            Map<String, dynamic>
          >(javaSettings, (value) => value.toMap()),
      'launchStage': launchStage,
      'nodeSettings':
          pulumi.Input.mapInputValue<
            NodeSettingsResponse,
            Map<String, dynamic>
          >(nodeSettings, (value) => value.toMap()),
      'phpSettings':
          pulumi.Input.mapInputValue<PhpSettingsResponse, Map<String, dynamic>>(
            phpSettings,
            (value) => value.toMap(),
          ),
      'pythonSettings':
          pulumi.Input.mapInputValue<
            PythonSettingsResponse,
            Map<String, dynamic>
          >(pythonSettings, (value) => value.toMap()),
      'restNumericEnums': restNumericEnums,
      'rubySettings':
          pulumi.Input.mapInputValue<
            RubySettingsResponse,
            Map<String, dynamic>
          >(rubySettings, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cppSettings: pulumi.decodeObjectInput(
        map['cppSettings'],
        CppSettingsResponse.fromMap,
      ),
      dotnetSettings: pulumi.decodeObjectInput(
        map['dotnetSettings'],
        DotnetSettingsResponse.fromMap,
      ),
      goSettings: pulumi.decodeObjectInput(
        map['goSettings'],
        GoSettingsResponse.fromMap,
      ),
      javaSettings: pulumi.decodeObjectInput(
        map['javaSettings'],
        JavaSettingsResponse.fromMap,
      ),
      launchStage: pulumi.decodeInput(map['launchStage'], pulumi.decodeString),
      nodeSettings: pulumi.decodeObjectInput(
        map['nodeSettings'],
        NodeSettingsResponse.fromMap,
      ),
      phpSettings: pulumi.decodeObjectInput(
        map['phpSettings'],
        PhpSettingsResponse.fromMap,
      ),
      pythonSettings: pulumi.decodeObjectInput(
        map['pythonSettings'],
        PythonSettingsResponse.fromMap,
      ),
      restNumericEnums: pulumi.decodeInput(
        map['restNumericEnums'],
        pulumi.decodeBool,
      ),
      rubySettings: pulumi.decodeObjectInput(
        map['rubySettings'],
        RubySettingsResponse.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
