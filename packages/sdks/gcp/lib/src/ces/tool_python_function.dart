// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_python_function_service_directory_config.dart';

class const ToolPythonFunction({
  /// (Output)
  /// The description of the Python function, parsed from the python code's
  /// docstring.
  final pulumi.Input<String?>? description,

  /// Optional. The name of the Python function to execute. Must match a Python function
  /// name defined in the python code. Case sensitive. If the name is not
  /// provided, the first function defined in the python code will be used.
  final pulumi.Input<String?>? name,

  /// Optional. The Python code to execute for the tool.
  final pulumi.Input<String?>? pythonCode,

  /// Service Directory configuration for the tool.
  /// Structure is documented below.
  final pulumi.Input<ToolPythonFunctionServiceDirectoryConfig?>?
  serviceDirectoryConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'pythonCode': ?pythonCode,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ToolPythonFunctionServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pythonCode: pulumi.decodeOptionalInput(
        map['pythonCode'],
        pulumi.decodeString,
      ),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ToolPythonFunctionServiceDirectoryConfig.fromMap,
      ),
    );
  }
}
