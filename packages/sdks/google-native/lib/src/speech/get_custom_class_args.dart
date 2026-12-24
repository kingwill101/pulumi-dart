// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_speech_v1_get_custom_class_args_doc}
/// Arguments for getCustomClass.
/// {@endtemplate}
/// {@macro pulumi_speech_v1_get_custom_class_args_doc}
class const GetCustomClassArgs({
  required final pulumi.Input<String> customClassId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customClassId': customClassId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customClassId: pulumi.decodeInput(
        map['customClassId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
