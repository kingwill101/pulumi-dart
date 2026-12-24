// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkservices_v1beta1_service_binding_networkservices_v1beta1_args_doc}
/// The set of arguments for ServiceBinding.
/// {@endtemplate}
/// {@macro pulumi_networkservices_v1beta1_service_binding_networkservices_v1beta1_args_doc}
class const ServiceBindingNetworkservicesV1beta1Args({
  /// Optional. A free-text description of the resource. Max length 1024 characters.
  final pulumi.Input<String?>? description,

  /// Optional. Set of label tags associated with the ServiceBinding resource.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Name of the ServiceBinding resource. It matches pattern `projects/*/locations/global/serviceBindings/service_binding_name`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The full Service Directory Service name of the format projects/*/locations/*/namespaces/*/services/*
  required final pulumi.Input<String> service,

  /// Required. Short name of the ServiceBinding resource to be created.
  required final pulumi.Input<String> serviceBindingId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'service': service,
      'serviceBindingId': serviceBindingId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      serviceBindingId: pulumi.decodeInput(
        map['serviceBindingId'],
        pulumi.decodeString,
      ),
    );
  }
}
