import 'package:pulumi/pulumi.dart' as pulumi;

import 'attribute_response_healthcare_v1beta1.dart';
import 'user_data_mapping_healthcare_v1beta1_args.dart';

/// Creates a new User data mapping in the parent consent store.
class UserDataMappingHealthcareV1beta1 extends pulumi.CustomResource {
  /// Indicates the time when this mapping was archived.
  late final pulumi.Output<String> archiveTime;

  /// Indicates whether this mapping is archived.
  late final pulumi.Output<bool> archived;
  late final pulumi.Output<String> consentStoreId;

  /// A unique identifier for the mapped resource.
  late final pulumi.Output<String> dataId;
  late final pulumi.Output<String> datasetId;
  late final pulumi.Output<String> location;

  /// Resource name of the User data mapping, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/consentStores/{consent_store_id}/userDataMappings/{user_data_mapping_id}`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Attributes of the resource. Only explicitly set attributes are displayed here. Attribute definitions with defaults set implicitly apply to these User data mappings. Attributes listed here must be single valued, that is, exactly one value is specified for the field "values" in each Attribute.
  late final pulumi.Output<List<AttributeResponseHealthcareV1beta1>>
  resourceAttributes;

  /// User's UUID provided by the client.
  late final pulumi.Output<String> userId;

  /// Creates a new [UserDataMappingHealthcareV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [UserDataMappingHealthcareV1beta1]. {@macro pulumi_healthcare_v1beta1_user_data_mapping_healthcare_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  UserDataMappingHealthcareV1beta1(
    String name, {
    UserDataMappingHealthcareV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:healthcare/v1beta1:UserDataMapping',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'consentStoreId',
             'datasetId',
             'location',
             'project',
           ],
         ).merge(options),
       ) {
    archiveTime = registerOutput<String>('archiveTime');
    archived = registerOutput<bool>('archived');
    consentStoreId = registerOutput<String>('consentStoreId');
    dataId = registerOutput<String>('dataId');
    datasetId = registerOutput<String>('datasetId');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    resourceAttributes =
        registerOutput<List<AttributeResponseHealthcareV1beta1>>(
          'resourceAttributes',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              AttributeResponseHealthcareV1beta1.fromMap,
            ),
          ),
        );
    userId = registerOutput<String>('userId');
  }

  /// Creates a typed reference to an existing [UserDataMappingHealthcareV1beta1] resource.
  UserDataMappingHealthcareV1beta1.reference(String urn)
    : super(
        'google-native:healthcare/v1beta1:UserDataMapping',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    archiveTime = registerOutput<String>('archiveTime');
    archived = registerOutput<bool>('archived');
    consentStoreId = registerOutput<String>('consentStoreId');
    dataId = registerOutput<String>('dataId');
    datasetId = registerOutput<String>('datasetId');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    resourceAttributes =
        registerOutput<List<AttributeResponseHealthcareV1beta1>>(
          'resourceAttributes',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              AttributeResponseHealthcareV1beta1.fromMap,
            ),
          ),
        );
    userId = registerOutput<String>('userId');
  }
}
