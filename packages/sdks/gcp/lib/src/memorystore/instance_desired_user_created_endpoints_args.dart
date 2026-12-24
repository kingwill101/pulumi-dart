// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_desired_user_created_endpoints_desired_user_created_endpoint.dart';

/// {@template pulumi_memorystore_instance_desired_user_created_endpoints_instance_desired_user_created_endpoints_args_doc}
/// The set of arguments for InstanceDesiredUserCreatedEndpoints.
/// {@endtemplate}
/// {@macro pulumi_memorystore_instance_desired_user_created_endpoints_instance_desired_user_created_endpoints_args_doc}
class const InstanceDesiredUserCreatedEndpointsArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A list of desired user endpoints
  /// Structure is documented below.
  final pulumi.Input<
    List<InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpoint>?
  >?
  desiredUserCreatedEndpoints,

  /// The name of the Memorystore instance these endpoints should be added to.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the region of the Memorystore instance these endpoints should be added to.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'desiredUserCreatedEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpoint>,
            List<Map<String, dynamic>>
          >(
            desiredUserCreatedEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'project': ?project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      desiredUserCreatedEndpoints: pulumi.decodeOptionalInput(
        map['desiredUserCreatedEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceDesiredUserCreatedEndpointsDesiredUserCreatedEndpoint.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
