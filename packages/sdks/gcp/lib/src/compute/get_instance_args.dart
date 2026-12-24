// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_instance_get_instance_args_doc}
/// Arguments for getInstance.
/// {@endtemplate}
/// {@macro pulumi_compute_get_instance_get_instance_args_doc}
class const GetInstanceArgs({
  /// The name of the instance. One of `name` or `selfLink` must be provided.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If `selfLink` is provided, this value is ignored.  If neither `selfLink`
  /// nor `project` are provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The self link of the instance. One of `name` or `selfLink` must be provided.
  final pulumi.Input<String?>? selfLink,

  /// The zone of the instance. If `selfLink` is provided, this
  /// value is ignored.  If neither `selfLink` nor `zone` are provided, the
  /// provider zone is used.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
