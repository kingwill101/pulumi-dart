import 'package:pulumi/pulumi.dart' as pulumi;

import 'escalation_args.dart';
import 'escalation_state.dart';
import 'escalation_step.dart';

class Escalation extends pulumi.CustomResource {
  /// The escalation creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The escalation ID. Generated when not set. Changing this forces a new resource to be created.
  late final pulumi.Output<String> escalationId;

  /// The escalation name, up to 128 characters.
  late final pulumi.Output<String> name;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;

  /// How many more times the steps run from the first while nobody acknowledges the alert, from 0 to 9. Each round starts a monitor's cooldown after the last step. Defaults to 0.
  late final pulumi.Output<int> repeat;

  /// The steps notified in order while nobody acknowledges the alert, up to 100. Each needs at least one of roles or user_ids.
  late final pulumi.Output<List<EscalationStep>> steps;

  /// The escalation last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [Escalation].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Escalation]. {@macro pulumi_index_escalation_escalation_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Escalation(
    String name, {
    EscalationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/escalation:Escalation',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    escalationId = registerOutput<String>('escalationId');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    repeat = registerOutput<int>('repeat');
    steps = registerOutput<List<EscalationStep>>(
      'steps',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, EscalationStep.fromMap),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [Escalation] resource's state with the given [name] and [id].
  static Escalation get(
    String name,
    pulumi.Input<String> id, {
    EscalationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Escalation._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Escalation._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/escalation:Escalation',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    escalationId = registerOutput<String>('escalationId');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    repeat = registerOutput<int>('repeat');
    steps = registerOutput<List<EscalationStep>>(
      'steps',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, EscalationStep.fromMap),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [Escalation] resource.
  Escalation.reference(String urn)
    : super(
        'appwrite:index/escalation:Escalation',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    escalationId = registerOutput<String>('escalationId');
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    repeat = registerOutput<int>('repeat');
    steps = registerOutput<List<EscalationStep>>(
      'steps',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, EscalationStep.fromMap),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }
}
