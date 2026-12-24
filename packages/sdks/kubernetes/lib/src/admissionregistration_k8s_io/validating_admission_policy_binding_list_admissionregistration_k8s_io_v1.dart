import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/list_meta.dart';
import 'validating_admission_policy_binding.dart';
import 'validating_admission_policy_binding_list_args.dart';

/// ValidatingAdmissionPolicyBindingList is a list of ValidatingAdmissionPolicyBinding.
class ValidatingAdmissionPolicyBindingListAdmissionregistrationK8sIoV1
    extends pulumi.CustomResource {
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  late final pulumi.Output<String> apiVersion;

  /// List of PolicyBinding.
  late final pulumi.Output<List<ValidatingAdmissionPolicyBinding>> items;

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  late final pulumi.Output<String> kind;

  /// metadata is the standard list metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  late final pulumi.Output<ListMeta> metadata;

  /// Creates a new [ValidatingAdmissionPolicyBindingListAdmissionregistrationK8sIoV1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ValidatingAdmissionPolicyBindingListAdmissionregistrationK8sIoV1]. {@macro pulumi_admissionregistration_k8s_io_v1_validating_admission_policy_binding_list_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ValidatingAdmissionPolicyBindingListAdmissionregistrationK8sIoV1(
    String name, {
    ValidatingAdmissionPolicyBindingListArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'kubernetes:admissionregistration.k8s.io/v1:ValidatingAdmissionPolicyBindingList',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    apiVersion = registerOutput<String>('apiVersion');
    items = registerOutput<List<ValidatingAdmissionPolicyBinding>>(
      'items',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          ValidatingAdmissionPolicyBinding.fromMap,
        ),
      ),
    );
    kind = registerOutput<String>('kind');
    metadata = registerOutput<ListMeta>(
      'metadata',
      decoder: (raw) => pulumi.decodeNullableObject(raw, ListMeta.fromMap),
    );
  }

  /// Creates a typed reference to an existing [ValidatingAdmissionPolicyBindingListAdmissionregistrationK8sIoV1] resource.
  ValidatingAdmissionPolicyBindingListAdmissionregistrationK8sIoV1.reference(
    String urn,
  ) : super(
        'kubernetes:admissionregistration.k8s.io/v1:ValidatingAdmissionPolicyBindingList',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    apiVersion = registerOutput<String>('apiVersion');
    items = registerOutput<List<ValidatingAdmissionPolicyBinding>>(
      'items',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(
          value,
          ValidatingAdmissionPolicyBinding.fromMap,
        ),
      ),
    );
    kind = registerOutput<String>('kind');
    metadata = registerOutput<ListMeta>(
      'metadata',
      decoder: (raw) => pulumi.decodeNullableObject(raw, ListMeta.fromMap),
    );
  }
}
