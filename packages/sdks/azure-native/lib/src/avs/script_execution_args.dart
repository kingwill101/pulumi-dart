import 'package:pulumi/pulumi.dart' as pulumi;

import 'pscredential_execution_parameter.dart';
import 'script_secure_string_execution_parameter.dart';
import 'script_string_execution_parameter.dart';

/// {@template pulumi_avs_script_execution_args_doc}
/// The set of arguments for ScriptExecution.
/// {@endtemplate}
/// {@macro pulumi_avs_script_execution_args_doc}
class const ScriptExecutionArgs({
  /// Error message if the script was able to run, but if the script itself had
  /// errors or powershell threw an exception
  final pulumi.Input<String?>? failureReason,

  /// Parameters that will be hidden/not visible to ARM, such as passwords and
  /// credentials
  final pulumi.Input<List<dynamic>?>? hiddenParameters,

  /// User-defined dictionary.
  final pulumi.Input<Map<String, dynamic>?>? namedOutputs,

  /// Standard output stream from the powershell execution
  final pulumi.Input<List<String>?>? output,

  /// Parameters the script will accept
  final pulumi.Input<List<dynamic>?>? parameters,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Time to live for the resource. If not provided, will be available for 60 days
  final pulumi.Input<String?>? retention,

  /// A reference to the script cmdlet resource if user is running a AVS script
  final pulumi.Input<String?>? scriptCmdletId,

  /// Name of the script cmdlet.
  final pulumi.Input<String?>? scriptExecutionName,

  /// Time limit for execution
  required final pulumi.Input<String> timeout,
}) {
  /// Typed view of [hiddenParameters].
  pulumi.Output<List<ScriptExecutionArgsHiddenParametersUnion>?>?
  get hiddenParametersValue => hiddenParameters
      ?.toOutput()
      .apply<List<ScriptExecutionArgsHiddenParametersUnion>?>(
        (value) => pulumi
            .decodeOptional<List<ScriptExecutionArgsHiddenParametersUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<ScriptExecutionArgsHiddenParametersUnion>(
                    items,
                    ScriptExecutionArgsHiddenParametersUnion.fromValue,
                  ),
            ),
      );

  /// Typed view of [parameters].
  pulumi.Output<List<ScriptExecutionArgsParametersUnion>?>?
  get parametersValue =>
      parameters?.toOutput().apply<List<ScriptExecutionArgsParametersUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<ScriptExecutionArgsParametersUnion>>(
              value,
              (items) => pulumi.decodeList<ScriptExecutionArgsParametersUnion>(
                items,
                ScriptExecutionArgsParametersUnion.fromValue,
              ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureReason': ?failureReason,
      'hiddenParameters': ?hiddenParameters,
      'namedOutputs': ?namedOutputs,
      'output': ?output,
      'parameters': ?parameters,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'retention': ?retention,
      'scriptCmdletId': ?scriptCmdletId,
      'scriptExecutionName': ?scriptExecutionName,
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      hiddenParameters: pulumi.decodeOptionalInput(
        map['hiddenParameters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      namedOutputs: pulumi.decodeOptionalInput(
        map['namedOutputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      output: pulumi.decodeOptionalInput(
        map['output'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retention: pulumi.decodeOptionalInput(
        map['retention'],
        pulumi.decodeString,
      ),
      scriptCmdletId: pulumi.decodeOptionalInput(
        map['scriptCmdletId'],
        pulumi.decodeString,
      ),
      scriptExecutionName: pulumi.decodeOptionalInput(
        map['scriptExecutionName'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ScriptExecutionArgsHiddenParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScriptExecutionArgsHiddenParametersUnion item => item,
    PSCredentialExecutionParameter item =>
      ScriptExecutionArgsHiddenParametersUnionAsPSCredentialExecutionParameter(
        item,
      ),
    ScriptSecureStringExecutionParameter item =>
      ScriptExecutionArgsHiddenParametersUnionAsScriptSecureStringExecutionParameter(
        item,
      ),
    ScriptStringExecutionParameter item =>
      ScriptExecutionArgsHiddenParametersUnionAsScriptStringExecutionParameter(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ScriptExecutionArgsHiddenParametersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScriptExecutionArgsHiddenParametersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Credential' =>
      ScriptExecutionArgsHiddenParametersUnionAsPSCredentialExecutionParameter(
        PSCredentialExecutionParameter.fromMap(map),
      ),
    'SecureValue' =>
      ScriptExecutionArgsHiddenParametersUnionAsScriptSecureStringExecutionParameter(
        ScriptSecureStringExecutionParameter.fromMap(map),
      ),
    'Value' =>
      ScriptExecutionArgsHiddenParametersUnionAsScriptStringExecutionParameter(
        ScriptStringExecutionParameter.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ScriptExecutionArgsHiddenParametersUnion discriminator',
    ),
  };
}

final class const ScriptExecutionArgsHiddenParametersUnionAsPSCredentialExecutionParameter(
  final PSCredentialExecutionParameter value,
) extends ScriptExecutionArgsHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Credential', ...value.toMap()};
}

final class const ScriptExecutionArgsHiddenParametersUnionAsScriptSecureStringExecutionParameter(
  final ScriptSecureStringExecutionParameter value,
) extends ScriptExecutionArgsHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureValue', ...value.toMap()};
}

final class const ScriptExecutionArgsHiddenParametersUnionAsScriptStringExecutionParameter(
  final ScriptStringExecutionParameter value,
) extends ScriptExecutionArgsHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Value', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class ScriptExecutionArgsParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScriptExecutionArgsParametersUnion item => item,
    PSCredentialExecutionParameter item =>
      ScriptExecutionArgsParametersUnionAsPSCredentialExecutionParameter(item),
    ScriptSecureStringExecutionParameter item =>
      ScriptExecutionArgsParametersUnionAsScriptSecureStringExecutionParameter(
        item,
      ),
    ScriptStringExecutionParameter item =>
      ScriptExecutionArgsParametersUnionAsScriptStringExecutionParameter(item),
    Map map => pulumi.decodeObject(
      map,
      ScriptExecutionArgsParametersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScriptExecutionArgsParametersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Credential' =>
      ScriptExecutionArgsParametersUnionAsPSCredentialExecutionParameter(
        PSCredentialExecutionParameter.fromMap(map),
      ),
    'SecureValue' =>
      ScriptExecutionArgsParametersUnionAsScriptSecureStringExecutionParameter(
        ScriptSecureStringExecutionParameter.fromMap(map),
      ),
    'Value' =>
      ScriptExecutionArgsParametersUnionAsScriptStringExecutionParameter(
        ScriptStringExecutionParameter.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ScriptExecutionArgsParametersUnion discriminator',
    ),
  };
}

final class const ScriptExecutionArgsParametersUnionAsPSCredentialExecutionParameter(
  final PSCredentialExecutionParameter value,
) extends ScriptExecutionArgsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Credential', ...value.toMap()};
}

final class const ScriptExecutionArgsParametersUnionAsScriptSecureStringExecutionParameter(
  final ScriptSecureStringExecutionParameter value,
) extends ScriptExecutionArgsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureValue', ...value.toMap()};
}

final class const ScriptExecutionArgsParametersUnionAsScriptStringExecutionParameter(
  final ScriptStringExecutionParameter value,
) extends ScriptExecutionArgsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Value', ...value.toMap()};
}
