import 'package:pulumi/pulumi.dart' as pulumi;

import 'binding_gkehub_v1beta_args.dart';
import 'membership_binding_lifecycle_state_response_gkehub_v1beta.dart';

/// Creates a MembershipBinding.
/// Auto-naming is currently not supported for this resource.
class BindingGkehubV1betaResource extends pulumi.CustomResource {
  /// When the membership binding was created.
  late final pulumi.Output<String> createTime;

  /// When the membership binding was deleted.
  late final pulumi.Output<String> deleteTime;

  /// Optional. Labels for this MembershipBinding.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// Required. The ID to use for the MembershipBinding.
  late final pulumi.Output<String> membershipBindingId;
  late final pulumi.Output<String> membershipId;

  /// The resource name for the membershipbinding itself `projects/{project}/locations/{location}/memberships/{membership}/bindings/{membershipbinding}`
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// A Scope resource name in the format `projects/*/locations/*/scopes/*`.
  late final pulumi.Output<String> scope;

  /// State of the membership binding resource.
  late final pulumi.Output<MembershipBindingLifecycleStateResponseGkehubV1beta>
  state;

  /// Google-generated UUID for this resource. This is unique across all membershipbinding resources. If a membershipbinding resource is deleted and another resource with the same name is created, it gets a different uid.
  late final pulumi.Output<String> uid;

  /// When the membership binding was last updated.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [BindingGkehubV1betaResource].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [BindingGkehubV1betaResource]. {@macro pulumi_gkehub_v1beta_binding_gkehub_v1beta_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  BindingGkehubV1betaResource(
    String name, {
    BindingGkehubV1betaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:gkehub/v1beta:Binding',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'location',
             'membershipBindingId',
             'membershipId',
             'project',
           ],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    deleteTime = registerOutput<String>('deleteTime');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    membershipBindingId = registerOutput<String>('membershipBindingId');
    membershipId = registerOutput<String>('membershipId');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    scope = registerOutput<String>('scope');
    state = registerOutput<MembershipBindingLifecycleStateResponseGkehubV1beta>(
      'state',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        MembershipBindingLifecycleStateResponseGkehubV1beta.fromMap,
      ),
    );
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [BindingGkehubV1betaResource] resource.
  BindingGkehubV1betaResource.reference(String urn)
    : super(
        'google-native:gkehub/v1beta:Binding',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    deleteTime = registerOutput<String>('deleteTime');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    membershipBindingId = registerOutput<String>('membershipBindingId');
    membershipId = registerOutput<String>('membershipId');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    scope = registerOutput<String>('scope');
    state = registerOutput<MembershipBindingLifecycleStateResponseGkehubV1beta>(
      'state',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        MembershipBindingLifecycleStateResponseGkehubV1beta.fromMap,
      ),
    );
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }
}
