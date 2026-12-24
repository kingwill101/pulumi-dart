// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_retail_v2alpha_get_control_retail_v2alpha_args_doc}
/// Arguments for getControl.
/// {@endtemplate}
/// {@macro pulumi_retail_v2alpha_get_control_retail_v2alpha_args_doc}
class const GetControlRetailV2alphaArgs({
  required final pulumi.Input<String> catalogId,
  required final pulumi.Input<String> controlId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'controlId': controlId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      controlId: pulumi.decodeInput(map['controlId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
