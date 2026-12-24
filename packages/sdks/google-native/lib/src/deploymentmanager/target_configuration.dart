// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_file.dart';
import 'import_file.dart';

class const TargetConfiguration({
  /// The configuration to use for this deployment.
  final pulumi.Input<ConfigFile?>? config,

  /// Specifies any files to import for this configuration. This can be used to import templates or other files. For example, you might import a text file in order to use the file in a template.
  final pulumi.Input<List<ImportFile>?>? imports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<ConfigFile, Map<String, dynamic>>(
            config,
            (value) => value.toMap(),
          ),
      'imports':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImportFile>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<ImportFile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ConfigFile.fromMap,
      ),
      imports: pulumi.decodeOptionalInput(
        map['imports'],
        (value) => pulumi.decodeObjectList(value, ImportFile.fromMap),
      ),
    );
  }
}
