// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_file_response.dart';
import 'import_file_response.dart';

class const TargetConfigurationResponse({
  /// The configuration to use for this deployment.
  required final pulumi.Input<ConfigFileResponse> config,

  /// Specifies any files to import for this configuration. This can be used to import templates or other files. For example, you might import a text file in order to use the file in a template.
  required final pulumi.Input<List<ImportFileResponse>> imports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<ConfigFileResponse, Map<String, dynamic>>(
            config,
            (value) => value.toMap(),
          ),
      'imports':
          pulumi.Input.mapInputValue<
            List<ImportFileResponse>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<
                  ImportFileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        ConfigFileResponse.fromMap,
      ),
      imports: pulumi.decodeInput(
        map['imports'],
        (value) => pulumi.decodeObjectList(value, ImportFileResponse.fromMap),
      ),
    );
  }
}
