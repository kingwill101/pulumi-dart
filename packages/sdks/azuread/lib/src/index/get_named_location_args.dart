// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_named_location_get_named_location_args_doc}
/// Arguments for getNamedLocation.
/// {@endtemplate}
/// {@macro pulumi_index_get_named_location_get_named_location_args_doc}
class const GetNamedLocationArgs({
  /// Specifies the display named of the named location to look up.
  required final pulumi.Input<String> displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'displayName': displayName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
    );
  }
}
