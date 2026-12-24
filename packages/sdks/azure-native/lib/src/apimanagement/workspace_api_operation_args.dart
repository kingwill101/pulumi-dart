// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_contract.dart';
import 'request_contract.dart';
import 'response_contract.dart';

/// {@template pulumi_apimanagement_workspace_api_operation_args_doc}
/// The set of arguments for WorkspaceApiOperation.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_api_operation_args_doc}
class const WorkspaceApiOperationArgs({
  /// API revision identifier. Must be unique in the current API Management service instance. Non-current revision has ;rev=n as a suffix where n is the revision number.
  required final pulumi.Input<String> apiId,

  /// Description of the operation. May include HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// Operation Name.
  required final pulumi.Input<String> displayName,

  /// A Valid HTTP Operation Method. Typical Http Methods like GET, PUT, POST but not limited by only them.
  required final pulumi.Input<String> method,

  /// Operation identifier within an API. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? operationId,

  /// Operation Policies
  final pulumi.Input<String?>? policies,

  /// An entity containing request details.
  final pulumi.Input<RequestContract?>? request,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Array of Operation responses.
  final pulumi.Input<List<ResponseContract>?>? responses,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Collection of URL template parameters.
  final pulumi.Input<List<ParameterContract>?>? templateParameters,

  /// Relative URL template identifying the target resource for this operation. May include parameters. Example: /customers/{cid}/orders/{oid}/?date={date}
  required final pulumi.Input<String> urlTemplate,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'description': ?description,
      'displayName': displayName,
      'method': method,
      'operationId': ?operationId,
      'policies': ?policies,
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            RequestContract,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'responses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResponseContract>,
            List<Map<String, dynamic>>
          >(
            responses,
            (value) =>
                pulumi.Input.encodeList<ResponseContract, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'serviceName': serviceName,
      'templateParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterContract>,
            List<Map<String, dynamic>>
          >(
            templateParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterContract,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlTemplate': urlTemplate,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        pulumi.decodeString,
      ),
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        RequestContract.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      responses: pulumi.decodeOptionalInput(
        map['responses'],
        (value) => pulumi.decodeObjectList(value, ResponseContract.fromMap),
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      templateParameters: pulumi.decodeOptionalInput(
        map['templateParameters'],
        (value) => pulumi.decodeObjectList(value, ParameterContract.fromMap),
      ),
      urlTemplate: pulumi.decodeInput(map['urlTemplate'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
