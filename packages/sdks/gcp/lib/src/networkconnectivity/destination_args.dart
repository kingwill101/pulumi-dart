// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_endpoint.dart';

/// {@template pulumi_networkconnectivity_destination_destination_args_doc}
/// The set of arguments for Destination.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_destination_destination_args_doc}
class const DestinationArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of this resource.
  final pulumi.Input<String?>? description,

  /// The list of DestinationEndpoint resources configured for the IP prefix.
  /// Structure is documented below.
  required final pulumi.Input<List<DestinationEndpoint>> endpoints,

  /// The IP prefix that represents your workload on another CSP.
  required final pulumi.Input<String> ipPrefix,

  /// User-defined labels.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the destination.
  required final pulumi.Input<String> location,

  /// The multicloud data transfer config of the destination.
  required final pulumi.Input<String> multicloudDataTransferConfig,

  /// The name of the destination.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'endpoints':
          pulumi.Input.mapInputValue<
            List<DestinationEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  DestinationEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipPrefix': ipPrefix,
      'labels': ?labels,
      'location': location,
      'multicloudDataTransferConfig': multicloudDataTransferConfig,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, DestinationEndpoint.fromMap),
      ),
      ipPrefix: pulumi.decodeInput(map['ipPrefix'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      multicloudDataTransferConfig: pulumi.decodeInput(
        map['multicloudDataTransferConfig'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
