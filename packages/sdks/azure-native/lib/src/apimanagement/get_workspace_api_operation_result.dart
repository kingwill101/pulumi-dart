// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_contract_response.dart';
import 'request_contract_response.dart';
import 'response_contract_response.dart';

/// Result data returned by getWorkspaceApiOperation.
class const GetWorkspaceApiOperationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of the operation. May include HTML formatting tags.
  final String? description,

  /// Operation Name.
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// A Valid HTTP Operation Method. Typical Http Methods like GET, PUT, POST but not limited by only them.
  final String? method,

  /// The name of the resource
  final String? name,

  /// Operation Policies
  final String? policies,

  /// An entity containing request details.
  final RequestContractResponse? request,

  /// Array of Operation responses.
  final List<ResponseContractResponse>? responses,

  /// Collection of URL template parameters.
  final List<ParameterContractResponse>? templateParameters,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Relative URL template identifying the target resource for this operation. May include parameters. Example: /customers/{cid}/orders/{oid}/?date={date}
  final String? urlTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'method': ?method,
      'name': ?name,
      'policies': ?policies,
      'request': ?request?.toMap(),
      'responses': ?switch (responses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResponseContractResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'templateParameters': ?switch (templateParameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ParameterContractResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'urlTemplate': ?urlTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      method: pulumi.decodeOptional(map['method'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptional(map['policies'], pulumi.decodeString),
      request: pulumi.decodeNullableObject(
        map['request'],
        RequestContractResponse.fromMap,
      ),
      responses: pulumi.decodeOptional(
        map['responses'],
        (value) =>
            pulumi.decodeObjectList(value, ResponseContractResponse.fromMap),
      ),
      templateParameters: pulumi.decodeOptional(
        map['templateParameters'],
        (value) =>
            pulumi.decodeObjectList(value, ParameterContractResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      urlTemplate: pulumi.decodeOptional(
        map['urlTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
