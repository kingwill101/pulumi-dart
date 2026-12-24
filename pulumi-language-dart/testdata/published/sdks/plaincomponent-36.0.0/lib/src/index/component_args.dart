// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'settings.dart';

/// {@template pulumi_index_component_args_doc}
/// The set of arguments for Component.
/// {@endtemplate}
/// {@macro pulumi_index_component_args_doc}
class const ComponentArgs({
  required final pulumi.Input<String> name,
  required final pulumi.Input<Settings> settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'settings': pulumi.Input.mapInputValue<Settings, Map<String, dynamic>>(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      settings: pulumi.decodeObjectInput(map['settings'], Settings.fromMap),
    );
  }
}
