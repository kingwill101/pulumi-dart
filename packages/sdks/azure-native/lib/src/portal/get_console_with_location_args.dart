// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_portal_get_console_with_location_args_doc}
/// Arguments for getConsoleWithLocation.
/// {@endtemplate}
/// {@macro pulumi_portal_get_console_with_location_args_doc}
class const GetConsoleWithLocationArgs({
  /// The name of the console
  required final pulumi.Input<String> consoleName,

  /// The provider location
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'consoleName': consoleName, 'location': location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleName: pulumi.decodeInput(map['consoleName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
