// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_portal_console_with_location_args_doc}
/// The set of arguments for ConsoleWithLocation.
/// {@endtemplate}
/// {@macro pulumi_portal_console_with_location_args_doc}
class const ConsoleWithLocationArgs({
  /// The name of the console
  final pulumi.Input<String?>? consoleName,

  /// The provider location
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'consoleName': ?consoleName, 'location': location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consoleName: pulumi.decodeOptionalInput(
        map['consoleName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
