// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbuild_get_trigger_get_trigger_args_doc}
/// Arguments for getTrigger.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_get_trigger_get_trigger_args_doc}
class const GetTriggerArgs({
  /// The Cloud Build location for the trigger.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The unique identifier for the trigger..
  required final pulumi.Input<String> triggerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'triggerId': triggerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      triggerId: pulumi.decodeInput(map['triggerId'], pulumi.decodeString),
    );
  }
}
