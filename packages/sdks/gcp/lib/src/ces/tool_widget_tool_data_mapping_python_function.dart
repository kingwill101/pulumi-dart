// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolWidgetToolDataMappingPythonFunction({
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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'pythonCode': ?pythonCode,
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
    );
  }
}
