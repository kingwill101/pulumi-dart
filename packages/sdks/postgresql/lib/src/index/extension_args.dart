// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_extension_extension_args_doc}
/// The set of arguments for Extension.
/// {@endtemplate}
/// {@macro pulumi_index_extension_extension_args_doc}
class const ExtensionArgs({
  /// When true, will also create any extensions that this extension depends on that are not already installed. (Default: false)
  final pulumi.Input<bool?>? createCascade,

  /// Which database to create the extension on. Defaults to provider database.
  final pulumi.Input<String?>? database,

  /// When true, will also drop all the objects that depend on the extension, and in turn all objects that depend on those objects. (Default: false)
  final pulumi.Input<bool?>? dropCascade,

  /// The name of the extension.
  final pulumi.Input<String?>? name,

  /// Sets the schema of an extension.
  final pulumi.Input<String?>? schema,

  /// Sets the version number of the extension.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createCascade': ?createCascade,
      'database': ?database,
      'dropCascade': ?dropCascade,
      'name': ?name,
      'schema': ?schema,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createCascade: pulumi.decodeOptionalInput(
        map['createCascade'],
        pulumi.decodeBool,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      dropCascade: pulumi.decodeOptionalInput(
        map['dropCascade'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
