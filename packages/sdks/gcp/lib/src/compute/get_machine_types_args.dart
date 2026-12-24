// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_machine_types_get_machine_types_args_doc}
/// Arguments for getMachineTypes.
/// {@endtemplate}
/// {@macro pulumi_compute_get_machine_types_get_machine_types_args_doc}
class const GetMachineTypesArgs({
  /// A filter expression that filters machine types listed in the response.
  final pulumi.Input<String?>? filter,

  /// Project from which to list available zones. Defaults to project declared in the provider.
  final pulumi.Input<String?>? project,

  /// Zone from which to list machine types.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
