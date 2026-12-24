// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_computelimit_shared_limit_args_doc}
/// The set of arguments for SharedLimit.
/// {@endtemplate}
/// {@macro pulumi_computelimit_shared_limit_args_doc}
class const SharedLimitArgs({
  /// The name of the Azure region.
  required final pulumi.Input<String> location,

  /// The name of the SharedLimit
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
