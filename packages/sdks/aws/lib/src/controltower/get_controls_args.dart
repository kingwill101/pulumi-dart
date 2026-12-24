// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_controltower_get_controls_get_controls_args_doc}
/// Arguments for getControls.
/// {@endtemplate}
/// {@macro pulumi_controltower_get_controls_get_controls_args_doc}
class const GetControlsArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARN of the organizational unit.
  required final pulumi.Input<String> targetIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'targetIdentifier': targetIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      targetIdentifier: pulumi.decodeInput(
        map['targetIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
