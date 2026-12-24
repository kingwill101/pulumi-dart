// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_instance_guest_attributes_get_instance_guest_attributes_args_doc}
/// Arguments for getInstanceGuestAttributes.
/// {@endtemplate}
/// {@macro pulumi_compute_get_instance_guest_attributes_get_instance_guest_attributes_args_doc}
class const GetInstanceGuestAttributesArgs({
  /// The name or selfLink of the instance.
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs.
  /// If `selfLink` is provided, this value is ignored.  If neither `selfLink`
  /// nor `project` are provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Path to query for the guest attributes. Consists of
  /// `namespace` name for the attributes followed with a `/`.
  final pulumi.Input<String?>? queryPath,
  final pulumi.Input<String?>? region,

  /// Key of a variable to get the value of. Consists of
  /// `namespace` name and `key` name for the variable separated by a `/`.
  final pulumi.Input<String?>? variableKey,

  /// The zone of the instance. If `selfLink` is provided, this
  /// value is ignored.  If neither `selfLink` nor `zone` are provided, the
  /// provider zone is used.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'project': ?project,
      'queryPath': ?queryPath,
      'region': ?region,
      'variableKey': ?variableKey,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queryPath: pulumi.decodeOptionalInput(
        map['queryPath'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      variableKey: pulumi.decodeOptionalInput(
        map['variableKey'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
