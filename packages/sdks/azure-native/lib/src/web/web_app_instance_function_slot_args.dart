// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_instance_function_slot_args_doc}
/// The set of arguments for WebAppInstanceFunctionSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_instance_function_slot_args_doc}
class const WebAppInstanceFunctionSlotArgs({
  /// Config information.
  final pulumi.Input<dynamic>? config,

  /// Config URI.
  final pulumi.Input<String?>? configHref,

  /// File list.
  final pulumi.Input<Map<String, String>?>? files,

  /// Function App ID.
  final pulumi.Input<String?>? functionAppId,

  /// Function name.
  final pulumi.Input<String?>? functionName,

  /// Function URI.
  final pulumi.Input<String?>? href,

  /// The invocation URL
  final pulumi.Input<String?>? invokeUrlTemplate,

  /// Gets or sets a value indicating whether the function is disabled
  final pulumi.Input<bool?>? isDisabled,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// The function language
  final pulumi.Input<String?>? language,

  /// Site name.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Script URI.
  final pulumi.Input<String?>? scriptHref,

  /// Script root path URI.
  final pulumi.Input<String?>? scriptRootPathHref,

  /// Secrets file URI.
  final pulumi.Input<String?>? secretsFileHref,

  /// Name of the deployment slot.
  required final pulumi.Input<String> slot,

  /// Test data used when testing via the Azure Portal.
  final pulumi.Input<String?>? testData,

  /// Test data URI.
  final pulumi.Input<String?>? testDataHref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config,
      'configHref': ?configHref,
      'files': ?files,
      'functionAppId': ?functionAppId,
      'functionName': ?functionName,
      'href': ?href,
      'invokeUrlTemplate': ?invokeUrlTemplate,
      'isDisabled': ?isDisabled,
      'kind': ?kind,
      'language': ?language,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'scriptHref': ?scriptHref,
      'scriptRootPathHref': ?scriptRootPathHref,
      'secretsFileHref': ?secretsFileHref,
      'slot': slot,
      'testData': ?testData,
      'testDataHref': ?testDataHref,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(map['config'], (value) => value),
      configHref: pulumi.decodeOptionalInput(
        map['configHref'],
        pulumi.decodeString,
      ),
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      functionAppId: pulumi.decodeOptionalInput(
        map['functionAppId'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      href: pulumi.decodeOptionalInput(map['href'], pulumi.decodeString),
      invokeUrlTemplate: pulumi.decodeOptionalInput(
        map['invokeUrlTemplate'],
        pulumi.decodeString,
      ),
      isDisabled: pulumi.decodeOptionalInput(
        map['isDisabled'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scriptHref: pulumi.decodeOptionalInput(
        map['scriptHref'],
        pulumi.decodeString,
      ),
      scriptRootPathHref: pulumi.decodeOptionalInput(
        map['scriptRootPathHref'],
        pulumi.decodeString,
      ),
      secretsFileHref: pulumi.decodeOptionalInput(
        map['secretsFileHref'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      testData: pulumi.decodeOptionalInput(
        map['testData'],
        pulumi.decodeString,
      ),
      testDataHref: pulumi.decodeOptionalInput(
        map['testDataHref'],
        pulumi.decodeString,
      ),
    );
  }
}
