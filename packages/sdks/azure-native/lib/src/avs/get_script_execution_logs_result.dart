import 'package:pulumi/pulumi.dart' as pulumi;

import 'pscredential_execution_parameter_response.dart';
import 'script_secure_string_execution_parameter_response.dart';
import 'script_string_execution_parameter_response.dart';
import 'system_data_response.dart';

/// Result data returned by getScriptExecutionLogs.
class const GetScriptExecutionLogsResult({
  /// Standard error output stream from the powershell execution
  final List<String>? errors,

  /// Error message if the script was able to run, but if the script itself had
  /// errors or powershell threw an exception
  final String? failureReason,

  /// Time the script execution was finished
  final String? finishedAt,

  /// Parameters that will be hidden/not visible to ARM, such as passwords and
  /// credentials
  final List<dynamic>? hiddenParameters,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Standard information out stream from the powershell execution
  final List<String>? information,

  /// The name of the resource
  final String? name,

  /// User-defined dictionary.
  final Map<String, dynamic>? namedOutputs,

  /// Standard output stream from the powershell execution
  final List<String>? output,

  /// Parameters the script will accept
  final List<dynamic>? parameters,

  /// The state of the script execution resource
  final String? provisioningState,

  /// Time to live for the resource. If not provided, will be available for 60 days
  final String? retention,

  /// A reference to the script cmdlet resource if user is running a AVS script
  final String? scriptCmdletId,

  /// Time the script execution was started
  final String? startedAt,

  /// Time the script execution was submitted
  final String? submittedAt,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Time limit for execution
  final String? timeout,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Standard warning out stream from the powershell execution
  final List<String>? warnings,
}) {
  /// Typed view of [hiddenParameters].
  List<GetScriptExecutionLogsResultHiddenParametersUnion>?
  get hiddenParametersValue => pulumi
      .decodeOptional<List<GetScriptExecutionLogsResultHiddenParametersUnion>>(
        hiddenParameters,
        (items) => pulumi
            .decodeList<GetScriptExecutionLogsResultHiddenParametersUnion>(
              items,
              GetScriptExecutionLogsResultHiddenParametersUnion.fromValue,
            ),
      );

  /// Typed view of [parameters].
  List<GetScriptExecutionLogsResultParametersUnion>? get parametersValue =>
      pulumi.decodeOptional<List<GetScriptExecutionLogsResultParametersUnion>>(
        parameters,
        (items) =>
            pulumi.decodeList<GetScriptExecutionLogsResultParametersUnion>(
              items,
              GetScriptExecutionLogsResultParametersUnion.fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors': ?errors,
      'failureReason': ?failureReason,
      'finishedAt': ?finishedAt,
      'hiddenParameters': ?hiddenParameters,
      'id': ?id,
      'information': ?information,
      'name': ?name,
      'namedOutputs': ?namedOutputs,
      'output': ?output,
      'parameters': ?parameters,
      'provisioningState': ?provisioningState,
      'retention': ?retention,
      'scriptCmdletId': ?scriptCmdletId,
      'startedAt': ?startedAt,
      'submittedAt': ?submittedAt,
      'systemData': ?systemData?.toMap(),
      'timeout': ?timeout,
      'type': ?type,
      'warnings': ?warnings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      finishedAt: pulumi.decodeOptional(map['finishedAt'], pulumi.decodeString),
      hiddenParameters: pulumi.decodeOptional(
        map['hiddenParameters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      information: pulumi.decodeOptional(
        map['information'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namedOutputs: pulumi.decodeOptional(
        map['namedOutputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      output: pulumi.decodeOptional(
        map['output'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retention: pulumi.decodeOptional(map['retention'], pulumi.decodeString),
      scriptCmdletId: pulumi.decodeOptional(
        map['scriptCmdletId'],
        pulumi.decodeString,
      ),
      startedAt: pulumi.decodeOptional(map['startedAt'], pulumi.decodeString),
      submittedAt: pulumi.decodeOptional(
        map['submittedAt'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      warnings: pulumi.decodeOptional(
        map['warnings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetScriptExecutionLogsResultHiddenParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetScriptExecutionLogsResultHiddenParametersUnion item => item,
    PSCredentialExecutionParameterResponse item =>
      GetScriptExecutionLogsResultHiddenParametersUnionAsPSCredentialExecutionParameterResponse(
        item,
      ),
    ScriptSecureStringExecutionParameterResponse item =>
      GetScriptExecutionLogsResultHiddenParametersUnionAsScriptSecureStringExecutionParameterResponse(
        item,
      ),
    ScriptStringExecutionParameterResponse item =>
      GetScriptExecutionLogsResultHiddenParametersUnionAsScriptStringExecutionParameterResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetScriptExecutionLogsResultHiddenParametersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetScriptExecutionLogsResultHiddenParametersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Credential' =>
      GetScriptExecutionLogsResultHiddenParametersUnionAsPSCredentialExecutionParameterResponse(
        PSCredentialExecutionParameterResponse.fromMap(map),
      ),
    'SecureValue' =>
      GetScriptExecutionLogsResultHiddenParametersUnionAsScriptSecureStringExecutionParameterResponse(
        ScriptSecureStringExecutionParameterResponse.fromMap(map),
      ),
    'Value' =>
      GetScriptExecutionLogsResultHiddenParametersUnionAsScriptStringExecutionParameterResponse(
        ScriptStringExecutionParameterResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetScriptExecutionLogsResultHiddenParametersUnion discriminator',
    ),
  };
}

final class const GetScriptExecutionLogsResultHiddenParametersUnionAsPSCredentialExecutionParameterResponse(
  final PSCredentialExecutionParameterResponse value,
) extends GetScriptExecutionLogsResultHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Credential', ...value.toMap()};
}

final class const GetScriptExecutionLogsResultHiddenParametersUnionAsScriptSecureStringExecutionParameterResponse(
  final ScriptSecureStringExecutionParameterResponse value,
) extends GetScriptExecutionLogsResultHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureValue', ...value.toMap()};
}

final class const GetScriptExecutionLogsResultHiddenParametersUnionAsScriptStringExecutionParameterResponse(
  final ScriptStringExecutionParameterResponse value,
) extends GetScriptExecutionLogsResultHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Value', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GetScriptExecutionLogsResultParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetScriptExecutionLogsResultParametersUnion item => item,
    PSCredentialExecutionParameterResponse item =>
      GetScriptExecutionLogsResultParametersUnionAsPSCredentialExecutionParameterResponse(
        item,
      ),
    ScriptSecureStringExecutionParameterResponse item =>
      GetScriptExecutionLogsResultParametersUnionAsScriptSecureStringExecutionParameterResponse(
        item,
      ),
    ScriptStringExecutionParameterResponse item =>
      GetScriptExecutionLogsResultParametersUnionAsScriptStringExecutionParameterResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetScriptExecutionLogsResultParametersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetScriptExecutionLogsResultParametersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Credential' =>
      GetScriptExecutionLogsResultParametersUnionAsPSCredentialExecutionParameterResponse(
        PSCredentialExecutionParameterResponse.fromMap(map),
      ),
    'SecureValue' =>
      GetScriptExecutionLogsResultParametersUnionAsScriptSecureStringExecutionParameterResponse(
        ScriptSecureStringExecutionParameterResponse.fromMap(map),
      ),
    'Value' =>
      GetScriptExecutionLogsResultParametersUnionAsScriptStringExecutionParameterResponse(
        ScriptStringExecutionParameterResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetScriptExecutionLogsResultParametersUnion discriminator',
    ),
  };
}

final class const GetScriptExecutionLogsResultParametersUnionAsPSCredentialExecutionParameterResponse(
  final PSCredentialExecutionParameterResponse value,
) extends GetScriptExecutionLogsResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Credential', ...value.toMap()};
}

final class const GetScriptExecutionLogsResultParametersUnionAsScriptSecureStringExecutionParameterResponse(
  final ScriptSecureStringExecutionParameterResponse value,
) extends GetScriptExecutionLogsResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureValue', ...value.toMap()};
}

final class const GetScriptExecutionLogsResultParametersUnionAsScriptStringExecutionParameterResponse(
  final ScriptStringExecutionParameterResponse value,
) extends GetScriptExecutionLogsResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Value', ...value.toMap()};
}
