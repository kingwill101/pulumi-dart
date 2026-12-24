// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'install_script_source_response.dart';

/// Server farm install script configuration.
class const InstallScriptResponse({
  /// Name of the install script.
  final pulumi.Input<String?>? name,

  /// Source of the install script.
  final pulumi.Input<InstallScriptSourceResponse?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            InstallScriptSourceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        InstallScriptSourceResponse.fromMap,
      ),
    );
  }
}
