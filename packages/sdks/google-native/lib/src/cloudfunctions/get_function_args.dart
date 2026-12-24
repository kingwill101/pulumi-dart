// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfunctions_v1_get_function_args_doc}
/// Arguments for getFunction.
/// {@endtemplate}
/// {@macro pulumi_cloudfunctions_v1_get_function_args_doc}
class const GetFunctionArgs({
  required final pulumi.Input<String> functionId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionId': functionId,
      'location': location,
      'project': ?project,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionId: pulumi.decodeInput(map['functionId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
