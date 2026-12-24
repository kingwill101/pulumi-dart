// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_agent_spec.dart';
import 'service_endpoint_spec.dart';
import 'service_interface.dart';
import 'service_mcp_server_spec.dart';

/// Input properties used for looking up and filtering Service resources.
class const ServiceState({
  /// The spec of the Agent. When set, the type of the Service is Agent.
  /// Structure is documented below.
  final pulumi.Input<ServiceAgentSpec?>? agentSpec,

  /// The timestamp when the resource was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the Service.
  final pulumi.Input<String?>? description,

  /// User-defined display name for the Service. Can have a maximum length of 63 characters.
  final pulumi.Input<String?>? displayName,

  /// The spec of the Endpoint. When set, the type of the Service is Endpoint.
  /// Structure is documented below.
  final pulumi.Input<ServiceEndpointSpec?>? endpointSpec,

  /// The connection details for the Service.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceInterface>?>? interfaces,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// The spec of the MCP Server. When set, the type of the Service is MCP Server.
  /// Structure is documented below.
  final pulumi.Input<ServiceMcpServerSpec?>? mcpServerSpec,

  /// The resource name of the Service.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The resource name of the resulting Agent, MCP Server, or Endpoint.
  final pulumi.Input<String?>? registryResource,

  /// The name of the Service.
  final pulumi.Input<String?>? serviceId,

  /// The timestamp when the resource was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAgentSpec,
            Map<String, dynamic>
          >(agentSpec, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'endpointSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceEndpointSpec,
            Map<String, dynamic>
          >(endpointSpec, (value) => value.toMap()),
      'interfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceInterface>,
            List<Map<String, dynamic>>
          >(
            interfaces,
            (value) =>
                pulumi.Input.encodeList<ServiceInterface, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'mcpServerSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMcpServerSpec,
            Map<String, dynamic>
          >(mcpServerSpec, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'registryResource': ?registryResource,
      'serviceId': ?serviceId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSpec: pulumi.decodeOptionalObjectInput(
        map['agentSpec'],
        ServiceAgentSpec.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      endpointSpec: pulumi.decodeOptionalObjectInput(
        map['endpointSpec'],
        ServiceEndpointSpec.fromMap,
      ),
      interfaces: pulumi.decodeOptionalInput(
        map['interfaces'],
        (value) => pulumi.decodeObjectList(value, ServiceInterface.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mcpServerSpec: pulumi.decodeOptionalObjectInput(
        map['mcpServerSpec'],
        ServiceMcpServerSpec.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      registryResource: pulumi.decodeOptionalInput(
        map['registryResource'],
        pulumi.decodeString,
      ),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
