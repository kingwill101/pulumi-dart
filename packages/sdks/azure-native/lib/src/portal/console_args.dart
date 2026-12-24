// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'console_create_properties.dart';

/// {@template pulumi_portal_console_args_doc}
/// The set of arguments for Console.
/// {@endtemplate}
/// {@macro pulumi_portal_console_args_doc}
class const ConsoleArgs({
  /// The name of the console
  final pulumi.Input<String?>? consoleName,

  /// Cloud shell properties for creating a console.
  required final pulumi.Input<ConsoleCreateProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consoleName': ?consoleName,
      'properties':
          pulumi.Input.mapInputValue<
            ConsoleCreateProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleName: pulumi.decodeOptionalInput(
        map['consoleName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ConsoleCreateProperties.fromMap,
      ),
    );
  }
}
