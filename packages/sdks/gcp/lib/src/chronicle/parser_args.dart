// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parser_low_code.dart';
import 'parser_version_info.dart';

/// {@template pulumi_chronicle_parser_parser_args_doc}
/// The set of arguments for Parser.
/// {@endtemplate}
/// {@macro pulumi_chronicle_parser_parser_args_doc}
class const ParserArgs({
  /// if the parser is built using config
  /// documentation:
  /// https://cloud.google.com/chronicle/docs/preview/parser-extensions/parsing-overview
  final pulumi.Input<String?>? cbn,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> instance,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> logtype,

  /// Message to represent LowCodeParser.
  /// Structure is documented below.
  final pulumi.Input<ParserLowCode?>? lowCode,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Flag to bypass parser validation when no logs are found.
  /// If enabled, the parser won't be be rejected during the validation
  /// phase when no logs are found.
  final pulumi.Input<bool?>? validatedOnEmptyLogs,

  /// If true, bypasses parser validation.
  /// If enabled, the parser won't be rejected during the validation
  /// phase and validation will be skipped.
  final pulumi.Input<bool?>? validationSkipped,

  /// ParserVersionInfo gives the version information of the parser and related
  /// properties like pinned etc.
  /// Structure is documented below.
  final pulumi.Input<ParserVersionInfo?>? versionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cbn': ?cbn,
      'deletionPolicy': ?deletionPolicy,
      'instance': instance,
      'location': location,
      'logtype': logtype,
      'lowCode':
          ?pulumi.Input.mapOptionalInputValue<
            ParserLowCode,
            Map<String, dynamic>
          >(lowCode, (value) => value.toMap()),
      'project': ?project,
      'validatedOnEmptyLogs': ?validatedOnEmptyLogs,
      'validationSkipped': ?validationSkipped,
      'versionInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ParserVersionInfo,
            Map<String, dynamic>
          >(versionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cbn: pulumi.decodeOptionalInput(map['cbn'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      logtype: pulumi.decodeInput(map['logtype'], pulumi.decodeString),
      lowCode: pulumi.decodeOptionalObjectInput(
        map['lowCode'],
        ParserLowCode.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      validatedOnEmptyLogs: pulumi.decodeOptionalInput(
        map['validatedOnEmptyLogs'],
        pulumi.decodeBool,
      ),
      validationSkipped: pulumi.decodeOptionalInput(
        map['validationSkipped'],
        pulumi.decodeBool,
      ),
      versionInfo: pulumi.decodeOptionalObjectInput(
        map['versionInfo'],
        ParserVersionInfo.fromMap,
      ),
    );
  }
}
