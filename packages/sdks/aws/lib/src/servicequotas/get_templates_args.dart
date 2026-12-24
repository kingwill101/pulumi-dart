// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicequotas_get_templates_get_templates_args_doc}
/// Arguments for getTemplates.
/// {@endtemplate}
/// {@macro pulumi_servicequotas_get_templates_get_templates_args_doc}
class const GetTemplatesArgs({
  /// AWS Region to which the quota increases apply.
  final pulumi.Input<String?>? awsRegion,

  /// AWS Region to which the quota increases apply. Use `aws.getRegion` instead.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'awsRegion': ?awsRegion, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
