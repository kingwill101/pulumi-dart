// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebAppInstanceFunctionSlot.
class const GetWebAppInstanceFunctionSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Config information.
  final dynamic config,

  /// Config URI.
  final String? configHref,

  /// File list.
  final Map<String, String>? files,

  /// Function App ID.
  final String? functionAppId,

  /// Function URI.
  final String? href,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The invocation URL
  final String? invokeUrlTemplate,

  /// Gets or sets a value indicating whether the function is disabled
  final bool? isDisabled,

  /// Kind of resource.
  final String? kind,

  /// The function language
  final String? language,

  /// The name of the resource
  final String? name,

  /// Script URI.
  final String? scriptHref,

  /// Script root path URI.
  final String? scriptRootPathHref,

  /// Secrets file URI.
  final String? secretsFileHref,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Test data used when testing via the Azure Portal.
  final String? testData,

  /// Test data URI.
  final String? testDataHref,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'config': ?config,
      'configHref': ?configHref,
      'files': ?files,
      'functionAppId': ?functionAppId,
      'href': ?href,
      'id': ?id,
      'invokeUrlTemplate': ?invokeUrlTemplate,
      'isDisabled': ?isDisabled,
      'kind': ?kind,
      'language': ?language,
      'name': ?name,
      'scriptHref': ?scriptHref,
      'scriptRootPathHref': ?scriptRootPathHref,
      'secretsFileHref': ?secretsFileHref,
      'systemData': ?systemData?.toMap(),
      'testData': ?testData,
      'testDataHref': ?testDataHref,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptional(map['config'], (value) => value),
      configHref: pulumi.decodeOptional(map['configHref'], pulumi.decodeString),
      files: pulumi.decodeOptional(
        map['files'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      functionAppId: pulumi.decodeOptional(
        map['functionAppId'],
        pulumi.decodeString,
      ),
      href: pulumi.decodeOptional(map['href'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      invokeUrlTemplate: pulumi.decodeOptional(
        map['invokeUrlTemplate'],
        pulumi.decodeString,
      ),
      isDisabled: pulumi.decodeOptional(map['isDisabled'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      language: pulumi.decodeOptional(map['language'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scriptHref: pulumi.decodeOptional(map['scriptHref'], pulumi.decodeString),
      scriptRootPathHref: pulumi.decodeOptional(
        map['scriptRootPathHref'],
        pulumi.decodeString,
      ),
      secretsFileHref: pulumi.decodeOptional(
        map['secretsFileHref'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      testData: pulumi.decodeOptional(map['testData'], pulumi.decodeString),
      testDataHref: pulumi.decodeOptional(
        map['testDataHref'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
