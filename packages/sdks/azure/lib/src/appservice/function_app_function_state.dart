// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_app_function_file.dart';

/// Input properties used for looking up and filtering FunctionAppFunction resources.
class const FunctionAppFunctionState({
  /// The config for this Function in JSON format.
  final pulumi.Input<String?>? configJson,

  /// The URL of the configuration JSON.
  final pulumi.Input<String?>? configUrl,

  /// Should this function be enabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A `file` block as detailed below. Changing this forces a new resource to be created.
  final pulumi.Input<List<FunctionAppFunctionFile>?>? files,

  /// The ID of the Function App in which this function should reside. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? functionAppId,

  /// The invocation URL.
  final pulumi.Input<String?>? invocationUrl,

  /// The language the Function is written in. Possible values are `CSharp`, `Custom`, `Java`, `Javascript`, `Python`, `PowerShell`, and `TypeScript`.
  ///
  /// &gt; **Note:** when using `Custom` language, you must specify the code handler in the `host.json` file for your function. See the [official docs](https://docs.microsoft.com/azure/azure-functions/functions-custom-handlers#hostjson) for more information.
  final pulumi.Input<String?>? language,

  /// The name of the function. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Script root path URL.
  final pulumi.Input<String?>? scriptRootPathUrl,

  /// The script URL.
  final pulumi.Input<String?>? scriptUrl,

  /// The URL for the Secrets File.
  final pulumi.Input<String?>? secretsFileUrl,

  /// The test data for the function.
  final pulumi.Input<String?>? testData,

  /// The Test data URL.
  final pulumi.Input<String?>? testDataUrl,

  /// The function URL.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configJson': ?configJson,
      'configUrl': ?configUrl,
      'enabled': ?enabled,
      'files':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionAppFunctionFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionAppFunctionFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'functionAppId': ?functionAppId,
      'invocationUrl': ?invocationUrl,
      'language': ?language,
      'name': ?name,
      'scriptRootPathUrl': ?scriptRootPathUrl,
      'scriptUrl': ?scriptUrl,
      'secretsFileUrl': ?secretsFileUrl,
      'testData': ?testData,
      'testDataUrl': ?testDataUrl,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configJson: pulumi.decodeOptionalInput(
        map['configJson'],
        pulumi.decodeString,
      ),
      configUrl: pulumi.decodeOptionalInput(
        map['configUrl'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) =>
            pulumi.decodeObjectList(value, FunctionAppFunctionFile.fromMap),
      ),
      functionAppId: pulumi.decodeOptionalInput(
        map['functionAppId'],
        pulumi.decodeString,
      ),
      invocationUrl: pulumi.decodeOptionalInput(
        map['invocationUrl'],
        pulumi.decodeString,
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scriptRootPathUrl: pulumi.decodeOptionalInput(
        map['scriptRootPathUrl'],
        pulumi.decodeString,
      ),
      scriptUrl: pulumi.decodeOptionalInput(
        map['scriptUrl'],
        pulumi.decodeString,
      ),
      secretsFileUrl: pulumi.decodeOptionalInput(
        map['secretsFileUrl'],
        pulumi.decodeString,
      ),
      testData: pulumi.decodeOptionalInput(
        map['testData'],
        pulumi.decodeString,
      ),
      testDataUrl: pulumi.decodeOptionalInput(
        map['testDataUrl'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
