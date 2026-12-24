// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_server_server_args_doc}
/// The set of arguments for Server.
/// {@endtemplate}
/// {@macro pulumi_index_server_server_args_doc}
class const ServerArgs({
  /// When true, will drop objects that depend on the server (such as user mappings), and in turn all objects that depend on those objects . (Default: false)
  final pulumi.Input<bool?>? dropCascade,

  /// The name of the foreign-data wrapper that manages the server.
  /// Changing this value
  /// will force the creation of a new resource as this value can only be set
  /// when the foreign server is created.
  required final pulumi.Input<String> fdwName,

  /// This clause specifies the options for the server. The options typically define the connection details of the server, but the actual names and values are dependent on the server's foreign-data wrapper.
  final pulumi.Input<Map<String, String>?>? options,

  /// The name of the foreign server to be created.
  required final pulumi.Input<String> serverName,

  /// By default, the user who defines the server becomes its owner. Set this value to configure the new owner of the foreign server.
  final pulumi.Input<String?>? serverOwner,

  /// Optional server type, potentially useful to foreign-data wrappers.
  /// Changing this value
  /// will force the creation of a new resource as this value can only be set
  /// when the foreign server is created.
  final pulumi.Input<String?>? serverType,

  /// Optional server version, potentially useful to foreign-data wrappers.
  final pulumi.Input<String?>? serverVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropCascade': ?dropCascade,
      'fdwName': fdwName,
      'options': ?options,
      'serverName': serverName,
      'serverOwner': ?serverOwner,
      'serverType': ?serverType,
      'serverVersion': ?serverVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropCascade: pulumi.decodeOptionalInput(
        map['dropCascade'],
        pulumi.decodeBool,
      ),
      fdwName: pulumi.decodeInput(map['fdwName'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      serverOwner: pulumi.decodeOptionalInput(
        map['serverOwner'],
        pulumi.decodeString,
      ),
      serverType: pulumi.decodeOptionalInput(
        map['serverType'],
        pulumi.decodeString,
      ),
      serverVersion: pulumi.decodeOptionalInput(
        map['serverVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
