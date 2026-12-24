// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parser_extension_dynamic_parsing.dart';
import 'parser_extension_field_extractors.dart';

/// Input properties used for looking up and filtering ParserExtension resources.
class const ParserExtensionState({
  /// Parser config could be a cbn snippet.
  final pulumi.Input<String?>? cbnSnippet,

  /// The time the parser extension was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A representation of a parser extension as dynamic parsing config.
  /// Structure is documented below.
  final pulumi.Input<ParserExtensionDynamicParsing?>? dynamicParsing,

  /// The latest extension
  /// validation report for this extension.
  final pulumi.Input<String?>? extensionValidationReport,

  /// A representation of a parser extension as a set of field extractors.
  /// Structure is documented below.
  final pulumi.Input<ParserExtensionFieldExtractors?>? fieldExtractors,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// The time the config was last serving live traffic.
  final pulumi.Input<String?>? lastLiveTime,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Raw log used to assist the user in creation of augmentation.
  final pulumi.Input<String?>? log,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? logType,

  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/logTypes/{logtype}/parserExtensions/{parserExtension}
  final pulumi.Input<String?>? name,

  /// Output only. The server-generated ID of the parser extension.
  final pulumi.Input<String?>? parserextension,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The state of the parser extension
  /// Possible values:
  /// NEW
  /// VALIDATING
  /// LIVE
  /// REJECTED
  /// INTERNAL_ERROR
  /// VALIDATED
  /// ARCHIVED
  /// VALIDATION_SKIPPED
  final pulumi.Input<String?>? state,

  /// The time the config state was last changed.
  final pulumi.Input<String?>? stateLastChangedTime,

  /// The validation report generated during extension validation.
  final pulumi.Input<String?>? validationReport,

  /// Flag to bypass parser extension validation.
  /// If enabled, the parser extension won't be rejected during the validation
  /// phase and validation will be skipped.
  final pulumi.Input<bool?>? validationSkipped,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cbnSnippet': ?cbnSnippet,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'dynamicParsing':
          ?pulumi.Input.mapOptionalInputValue<
            ParserExtensionDynamicParsing,
            Map<String, dynamic>
          >(dynamicParsing, (value) => value.toMap()),
      'extensionValidationReport': ?extensionValidationReport,
      'fieldExtractors':
          ?pulumi.Input.mapOptionalInputValue<
            ParserExtensionFieldExtractors,
            Map<String, dynamic>
          >(fieldExtractors, (value) => value.toMap()),
      'instance': ?instance,
      'lastLiveTime': ?lastLiveTime,
      'location': ?location,
      'log': ?log,
      'logType': ?logType,
      'name': ?name,
      'parserextension': ?parserextension,
      'project': ?project,
      'state': ?state,
      'stateLastChangedTime': ?stateLastChangedTime,
      'validationReport': ?validationReport,
      'validationSkipped': ?validationSkipped,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cbnSnippet: pulumi.decodeOptionalInput(
        map['cbnSnippet'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      dynamicParsing: pulumi.decodeOptionalObjectInput(
        map['dynamicParsing'],
        ParserExtensionDynamicParsing.fromMap,
      ),
      extensionValidationReport: pulumi.decodeOptionalInput(
        map['extensionValidationReport'],
        pulumi.decodeString,
      ),
      fieldExtractors: pulumi.decodeOptionalObjectInput(
        map['fieldExtractors'],
        ParserExtensionFieldExtractors.fromMap,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      lastLiveTime: pulumi.decodeOptionalInput(
        map['lastLiveTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      log: pulumi.decodeOptionalInput(map['log'], pulumi.decodeString),
      logType: pulumi.decodeOptionalInput(map['logType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parserextension: pulumi.decodeOptionalInput(
        map['parserextension'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateLastChangedTime: pulumi.decodeOptionalInput(
        map['stateLastChangedTime'],
        pulumi.decodeString,
      ),
      validationReport: pulumi.decodeOptionalInput(
        map['validationReport'],
        pulumi.decodeString,
      ),
      validationSkipped: pulumi.decodeOptionalInput(
        map['validationSkipped'],
        pulumi.decodeBool,
      ),
    );
  }
}
