// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_portal_get_console_args_doc}
/// Arguments for getConsole.
/// {@endtemplate}
/// {@macro pulumi_portal_get_console_args_doc}
class const GetConsoleArgs({
  /// The name of the console
  required final pulumi.Input<String> consoleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'consoleName': consoleName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleName: pulumi.decodeInput(map['consoleName'], pulumi.decodeString),
    );
  }
}
