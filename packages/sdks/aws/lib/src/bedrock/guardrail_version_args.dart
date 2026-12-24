// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_version_timeouts.dart';

/// {@template pulumi_bedrock_guardrail_version_guardrail_version_args_doc}
/// The set of arguments for GuardrailVersion.
/// {@endtemplate}
/// {@macro pulumi_bedrock_guardrail_version_guardrail_version_args_doc}
class const GuardrailVersionArgs({
  /// Description of the Guardrail version.
  final pulumi.Input<String?>? description,

  /// Guardrail ARN.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> guardrailArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to retain the old version of a previously deployed Guardrail. Default is `false`.
  final pulumi.Input<bool?>? skipDestroy,
  final pulumi.Input<GuardrailVersionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'guardrailArn': guardrailArn,
      'region': ?region,
      'skipDestroy': ?skipDestroy,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailVersionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      guardrailArn: pulumi.decodeInput(
        map['guardrailArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        GuardrailVersionTimeouts.fromMap,
      ),
    );
  }
}
