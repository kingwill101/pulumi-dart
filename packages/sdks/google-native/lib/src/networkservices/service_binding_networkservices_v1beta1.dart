import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_binding_networkservices_v1beta1_args.dart';

/// Creates a new ServiceBinding in a given project and location.
class ServiceBindingNetworkservicesV1beta1 extends pulumi.CustomResource {
  /// The timestamp when the resource was created.
  late final pulumi.Output<String> createTime;

  /// Optional. A free-text description of the resource. Max length 1024 characters.
  late final pulumi.Output<String> description;

  /// Optional. Set of label tags associated with the ServiceBinding resource.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Name of the ServiceBinding resource. It matches pattern `projects/*/locations/global/serviceBindings/service_binding_name`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// The full Service Directory Service name of the format projects/*/locations/*/namespaces/*/services/*
  late final pulumi.Output<String> service;

  /// Required. Short name of the ServiceBinding resource to be created.
  late final pulumi.Output<String> serviceBindingId;

  /// The unique identifier of the Service Directory Service against which the Service Binding resource is validated. This is populated when the Service Binding resource is used in another resource (like Backend Service). This is of the UUID4 format.
  late final pulumi.Output<String> serviceId;

  /// The timestamp when the resource was updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [ServiceBindingNetworkservicesV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ServiceBindingNetworkservicesV1beta1]. {@macro pulumi_networkservices_v1beta1_service_binding_networkservices_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ServiceBindingNetworkservicesV1beta1(
    String name, {
    ServiceBindingNetworkservicesV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:networkservices/v1beta1:ServiceBinding',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'project', 'serviceBindingId'],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    service = registerOutput<String>('service');
    serviceBindingId = registerOutput<String>('serviceBindingId');
    serviceId = registerOutput<String>('serviceId');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [ServiceBindingNetworkservicesV1beta1] resource.
  ServiceBindingNetworkservicesV1beta1.reference(String urn)
    : super(
        'google-native:networkservices/v1beta1:ServiceBinding',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    service = registerOutput<String>('service');
    serviceBindingId = registerOutput<String>('serviceBindingId');
    serviceId = registerOutput<String>('serviceId');
    updateTime = registerOutput<String>('updateTime');
  }
}
