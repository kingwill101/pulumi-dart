// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_operation_request.dart';
import 'api_operation_response.dart';
import 'api_operation_template_parameter.dart';

/// {@template pulumi_apimanagement_api_operation_api_operation_args_doc}
/// The set of arguments for ApiOperation.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_operation_api_operation_args_doc}
class const ApiOperationArgs({
  /// The Name of the API Management Service where the API exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The name of the API within the API Management Service where this API Operation should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiName,

  /// A description for this API Operation, which may include HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// The Display Name for this API Management Operation.
  required final pulumi.Input<String> displayName,

  /// The HTTP Method used for this API Management Operation, like `GET`, `DELETE`, `PUT` or `POST` - but not limited to these values.
  required final pulumi.Input<String> method,

  /// A unique identifier for this API Operation. Changing this forces a new resource to be created.
  required final pulumi.Input<String> operationId,

  /// A `request` block as defined below.
  final pulumi.Input<ApiOperationRequest?>? request,

  /// The Name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// One or more `response` blocks as defined below.
  final pulumi.Input<List<ApiOperationResponse>?>? responses,

  /// One or more `templateParameter` blocks as defined below. Required if `urlTemplate` contains one or more parameters.
  final pulumi.Input<List<ApiOperationTemplateParameter>?>? templateParameters,

  /// The relative URL Template identifying the target resource for this operation, which may include parameters.
  required final pulumi.Input<String> urlTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'apiName': apiName,
      'description': ?description,
      'displayName': displayName,
      'method': method,
      'operationId': operationId,
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            ApiOperationRequest,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'responses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationResponse>,
            List<Map<String, dynamic>>
          >(
            responses,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationTemplateParameter>,
            List<Map<String, dynamic>>
          >(
            templateParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationTemplateParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlTemplate': urlTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        ApiOperationRequest.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      responses: pulumi.decodeOptionalInput(
        map['responses'],
        (value) => pulumi.decodeObjectList(value, ApiOperationResponse.fromMap),
      ),
      templateParameters: pulumi.decodeOptionalInput(
        map['templateParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiOperationTemplateParameter.fromMap,
        ),
      ),
      urlTemplate: pulumi.decodeInput(map['urlTemplate'], pulumi.decodeString),
    );
  }
}
