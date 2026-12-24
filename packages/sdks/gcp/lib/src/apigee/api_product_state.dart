// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_product_attribute.dart';
import 'api_product_graphql_operation_group.dart';
import 'api_product_grpc_operation_group.dart';
import 'api_product_operation_group.dart';

/// Input properties used for looking up and filtering ApiProduct resources.
class const ApiProductState({
  /// Comma-separated list of API resources to be bundled in the API product. By default, the resource paths are mapped from the proxy.pathsuffix variable.
  /// The proxy path suffix is defined as the URI fragment following the ProxyEndpoint base path. For example, if the apiResources element is defined to be /forecastrss and the base path defined for the API proxy is /weather, then only requests to /weather/forecastrss are permitted by the API product.
  final pulumi.Input<List<String>?>? apiResources,

  /// Flag that specifies how API keys are approved to access the APIs defined by the API product.
  /// Valid values are `auto` or `manual`.
  /// Possible values are: `auto`, `manual`.
  final pulumi.Input<String?>? approvalType,

  /// Array of attributes that may be used to extend the default API product profile with customer-specific metadata. You can specify a maximum of 18 attributes.
  /// Use this property to specify the access level of the API product as either public, private, or internal.
  /// Structure is documented below.
  final pulumi.Input<List<ApiProductAttribute>?>? attributes,

  /// Response only. Creation time of this environment as milliseconds since epoch.
  final pulumi.Input<String?>? createdAt,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the API product. Include key information about the API product that is not captured by other fields.
  final pulumi.Input<String?>? description,

  /// Name displayed in the UI or developer portal to developers registering for API access.
  final pulumi.Input<String?>? displayName,

  /// Comma-separated list of environment names to which the API product is bound. Requests to environments that are not listed are rejected.
  /// By specifying one or more environments, you can bind the resources listed in the API product to a specific environment, preventing developers from accessing those resources through API proxies deployed in another environment.
  final pulumi.Input<List<String>?>? environments,

  /// Configuration used to group Apigee proxies or remote services with graphQL operation name, graphQL operation type and quotas. This grouping allows us to precisely set quota for a particular combination of graphQL name and operation type for a particular proxy request. If graphQL name is not set, this would imply quota will be applied on all graphQL requests matching the operation type.
  /// Structure is documented below.
  final pulumi.Input<ApiProductGraphqlOperationGroup?>? graphqlOperationGroup,

  /// Optional. Configuration used to group Apigee proxies with gRPC services and method names. This grouping allows us to set quota for a particular proxy with the gRPC service name and method. If a method name is not set, this implies quota and authorization are applied to all gRPC methods implemented by that proxy for that particular gRPC service.
  /// Structure is documented below.
  final pulumi.Input<ApiProductGrpcOperationGroup?>? grpcOperationGroup,

  /// Response only. Modified time of this environment as milliseconds since epoch.
  final pulumi.Input<String?>? lastModifiedAt,

  /// Internal name of the API product.
  final pulumi.Input<String?>? name,

  /// Configuration used to group Apigee proxies or remote services with resources, method types, and quotas. The resource refers to the resource URI (excluding the base path). With this grouping, the API product creator is able to fine-tune and give precise control over which REST methods have access to specific resources and how many calls can be made (using the quota setting).
  /// Note: The apiResources setting cannot be specified for both the API product and operation group; otherwise the call will fail.
  /// Structure is documented below.
  final pulumi.Input<ApiProductOperationGroup?>? operationGroup,

  /// The Apigee Organization associated with the Apigee API product,
  /// in the format `organizations/{{org_name}}`.
  final pulumi.Input<String?>? orgId,

  /// Comma-separated list of API proxy names to which this API product is bound. By specifying API proxies, you can associate resources in the API product with specific API proxies, preventing developers from accessing those resources through other API proxies.
  /// Apigee rejects requests to API proxies that are not listed.
  final pulumi.Input<List<String>?>? proxies,

  /// Number of request messages permitted per app by this API product for the specified quotaInterval and quotaTimeUnit.
  /// For example, a quota of 50, for a quotaInterval of 12 and a quotaTimeUnit of hours means 50 requests are allowed every 12 hours.
  final pulumi.Input<String?>? quota,

  /// Scope of the quota decides how the quota counter gets applied and evaluate for quota violation. If the Scope is set as PROXY, then all the operations defined for the APIproduct that are associated with the same proxy will share the same quota counter set at the APIproduct level, making it a global counter at a proxy level. If the Scope is set as OPERATION, then each operations get the counter set at the API product dedicated, making it a local counter. Note that, the QuotaCounterScope applies only when an operation does not have dedicated quota set for itself.
  /// Possible values are: `QUOTA_COUNTER_SCOPE_UNSPECIFIED`, `PROXY`, `OPERATION`.
  final pulumi.Input<String?>? quotaCounterScope,

  /// Time interval over which the number of request messages is calculated.
  final pulumi.Input<String?>? quotaInterval,

  /// Time unit defined for the quotaInterval. Valid values include second, minute, hour, day, month or year.
  final pulumi.Input<String?>? quotaTimeUnit,

  /// Comma-separated list of OAuth scopes that are validated at runtime. Apigee validates that the scopes in any access token presented match the scopes defined in the OAuth policy associated with the API product.
  final pulumi.Input<List<String>?>? scopes,

  /// Optional. The resource ID of the parent Space. If not set, the parent resource will be the Organization.
  final pulumi.Input<String?>? space,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiResources': ?apiResources,
      'approvalType': ?approvalType,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiProductAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  ApiProductAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': ?createdAt,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'environments': ?environments,
      'graphqlOperationGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ApiProductGraphqlOperationGroup,
            Map<String, dynamic>
          >(graphqlOperationGroup, (value) => value.toMap()),
      'grpcOperationGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ApiProductGrpcOperationGroup,
            Map<String, dynamic>
          >(grpcOperationGroup, (value) => value.toMap()),
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'operationGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ApiProductOperationGroup,
            Map<String, dynamic>
          >(operationGroup, (value) => value.toMap()),
      'orgId': ?orgId,
      'proxies': ?proxies,
      'quota': ?quota,
      'quotaCounterScope': ?quotaCounterScope,
      'quotaInterval': ?quotaInterval,
      'quotaTimeUnit': ?quotaTimeUnit,
      'scopes': ?scopes,
      'space': ?space,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiResources: pulumi.decodeOptionalInput(
        map['apiResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      approvalType: pulumi.decodeOptionalInput(
        map['approvalType'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(value, ApiProductAttribute.fromMap),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      graphqlOperationGroup: pulumi.decodeOptionalObjectInput(
        map['graphqlOperationGroup'],
        ApiProductGraphqlOperationGroup.fromMap,
      ),
      grpcOperationGroup: pulumi.decodeOptionalObjectInput(
        map['grpcOperationGroup'],
        ApiProductGrpcOperationGroup.fromMap,
      ),
      lastModifiedAt: pulumi.decodeOptionalInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operationGroup: pulumi.decodeOptionalObjectInput(
        map['operationGroup'],
        ApiProductOperationGroup.fromMap,
      ),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      proxies: pulumi.decodeOptionalInput(
        map['proxies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      quota: pulumi.decodeOptionalInput(map['quota'], pulumi.decodeString),
      quotaCounterScope: pulumi.decodeOptionalInput(
        map['quotaCounterScope'],
        pulumi.decodeString,
      ),
      quotaInterval: pulumi.decodeOptionalInput(
        map['quotaInterval'],
        pulumi.decodeString,
      ),
      quotaTimeUnit: pulumi.decodeOptionalInput(
        map['quotaTimeUnit'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      space: pulumi.decodeOptionalInput(map['space'], pulumi.decodeString),
    );
  }
}
