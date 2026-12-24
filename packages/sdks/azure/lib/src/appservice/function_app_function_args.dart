// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_app_function_file.dart';

/// {@template pulumi_appservice_function_app_function_function_app_function_args_doc}
/// The set of arguments for FunctionAppFunction.
/// {@endtemplate}
/// {@macro pulumi_appservice_function_app_function_function_app_function_args_doc}
class const FunctionAppFunctionArgs({
  /// The config for this Function in JSON format.
  required final pulumi.Input<String> configJson,

  /// Should this function be enabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A `file` block as detailed below. Changing this forces a new resource to be created.
  final pulumi.Input<List<FunctionAppFunctionFile>?>? files,

  /// The ID of the Function App in which this function should reside. Changing this forces a new resource to be created.
  required final pulumi.Input<String> functionAppId,

  /// The language the Function is written in. Possible values are `CSharp`, `Custom`, `Java`, `Javascript`, `Python`, `PowerShell`, and `TypeScript`.
  ///
  /// &gt; **Note:** when using `Custom` language, you must specify the code handler in the `host.json` file for your function. See the [official docs](https://docs.microsoft.com/azure/azure-functions/functions-custom-handlers#hostjson) for more information.
  final pulumi.Input<String?>? language,

  /// The name of the function. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The test data for the function.
  final pulumi.Input<String?>? testData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configJson': configJson,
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
      'functionAppId': functionAppId,
      'language': ?language,
      'name': ?name,
      'testData': ?testData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configJson: pulumi.decodeInput(map['configJson'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) =>
            pulumi.decodeObjectList(value, FunctionAppFunctionFile.fromMap),
      ),
      functionAppId: pulumi.decodeInput(
        map['functionAppId'],
        pulumi.decodeString,
      ),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      testData: pulumi.decodeOptionalInput(
        map['testData'],
        pulumi.decodeString,
      ),
    );
  }
}
