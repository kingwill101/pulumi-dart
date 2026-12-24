import 'package:pulumi/pulumi.dart' as pulumi;

import 'pscredential_execution_parameter_response.dart';
import 'script_secure_string_execution_parameter_response.dart';
import 'script_string_execution_parameter_response.dart';
import 'system_data_response.dart';

/// Result data returned by getScriptExecution.
class const GetScriptExecutionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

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
  List<GetScriptExecutionResultHiddenParametersUnion>?
  get hiddenParametersValue => pulumi
      .decodeOptional<List<GetScriptExecutionResultHiddenParametersUnion>>(
        hiddenParameters,
        (items) =>
            pulumi.decodeList<GetScriptExecutionResultHiddenParametersUnion>(
              items,
              GetScriptExecutionResultHiddenParametersUnion.fromValue,
            ),
      );

  /// Typed view of [parameters].
  List<GetScriptExecutionResultParametersUnion>? get parametersValue =>
      pulumi.decodeOptional<List<GetScriptExecutionResultParametersUnion>>(
        parameters,
        (items) => pulumi.decodeList<GetScriptExecutionResultParametersUnion>(
          items,
          GetScriptExecutionResultParametersUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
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
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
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
sealed class GetScriptExecutionResultHiddenParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetScriptExecutionResultHiddenParametersUnion item => item,
    PSCredentialExecutionParameterResponse item =>
      GetScriptExecutionResultHiddenParametersUnionAsPSCredentialExecutionParameterResponse(
        item,
      ),
    ScriptSecureStringExecutionParameterResponse item =>
      GetScriptExecutionResultHiddenParametersUnionAsScriptSecureStringExecutionParameterResponse(
        item,
      ),
    ScriptStringExecutionParameterResponse item =>
      GetScriptExecutionResultHiddenParametersUnionAsScriptStringExecutionParameterResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetScriptExecutionResultHiddenParametersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetScriptExecutionResultHiddenParametersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Credential' =>
      GetScriptExecutionResultHiddenParametersUnionAsPSCredentialExecutionParameterResponse(
        PSCredentialExecutionParameterResponse.fromMap(map),
      ),
    'SecureValue' =>
      GetScriptExecutionResultHiddenParametersUnionAsScriptSecureStringExecutionParameterResponse(
        ScriptSecureStringExecutionParameterResponse.fromMap(map),
      ),
    'Value' =>
      GetScriptExecutionResultHiddenParametersUnionAsScriptStringExecutionParameterResponse(
        ScriptStringExecutionParameterResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetScriptExecutionResultHiddenParametersUnion discriminator',
    ),
  };
}

final class const GetScriptExecutionResultHiddenParametersUnionAsPSCredentialExecutionParameterResponse(
  final PSCredentialExecutionParameterResponse value,
) extends GetScriptExecutionResultHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Credential', ...value.toMap()};
}

final class const GetScriptExecutionResultHiddenParametersUnionAsScriptSecureStringExecutionParameterResponse(
  final ScriptSecureStringExecutionParameterResponse value,
) extends GetScriptExecutionResultHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureValue', ...value.toMap()};
}

final class const GetScriptExecutionResultHiddenParametersUnionAsScriptStringExecutionParameterResponse(
  final ScriptStringExecutionParameterResponse value,
) extends GetScriptExecutionResultHiddenParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Value', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GetScriptExecutionResultParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetScriptExecutionResultParametersUnion item => item,
    PSCredentialExecutionParameterResponse item =>
      GetScriptExecutionResultParametersUnionAsPSCredentialExecutionParameterResponse(
        item,
      ),
    ScriptSecureStringExecutionParameterResponse item =>
      GetScriptExecutionResultParametersUnionAsScriptSecureStringExecutionParameterResponse(
        item,
      ),
    ScriptStringExecutionParameterResponse item =>
      GetScriptExecutionResultParametersUnionAsScriptStringExecutionParameterResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetScriptExecutionResultParametersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetScriptExecutionResultParametersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Credential' =>
      GetScriptExecutionResultParametersUnionAsPSCredentialExecutionParameterResponse(
        PSCredentialExecutionParameterResponse.fromMap(map),
      ),
    'SecureValue' =>
      GetScriptExecutionResultParametersUnionAsScriptSecureStringExecutionParameterResponse(
        ScriptSecureStringExecutionParameterResponse.fromMap(map),
      ),
    'Value' =>
      GetScriptExecutionResultParametersUnionAsScriptStringExecutionParameterResponse(
        ScriptStringExecutionParameterResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetScriptExecutionResultParametersUnion discriminator',
    ),
  };
}

final class const GetScriptExecutionResultParametersUnionAsPSCredentialExecutionParameterResponse(
  final PSCredentialExecutionParameterResponse value,
) extends GetScriptExecutionResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Credential', ...value.toMap()};
}

final class const GetScriptExecutionResultParametersUnionAsScriptSecureStringExecutionParameterResponse(
  final ScriptSecureStringExecutionParameterResponse value,
) extends GetScriptExecutionResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SecureValue', ...value.toMap()};
}

final class const GetScriptExecutionResultParametersUnionAsScriptStringExecutionParameterResponse(
  final ScriptStringExecutionParameterResponse value,
) extends GetScriptExecutionResultParametersUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Value', ...value.toMap()};
}
