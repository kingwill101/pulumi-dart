import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_variable_args.dart';
import 'function_variable_state.dart';

class FunctionVariable extends pulumi.CustomResource {
  /// The variable creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The function ID this variable belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> functionId;

  /// The variable key (name).
  late final pulumi.Output<String> key;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Whether the variable is secret. Secret variables can only be updated or deleted, never read.
  late final pulumi.Output<bool?> secret;

  /// The variable last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The variable value. Stored in Terraform state; prefer value_wo, which is not. Exactly one of value or valueWo must be set.
  late final pulumi.Output<String?> value;

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The variable value, as a write-only argument. Read from the configuration during apply and never persisted. Change valueWoVersion to apply a new value, since Terraform cannot detect a change in a value it does not store. Requires Terraform 1.11 or later.
  late final pulumi.Output<String?> valueWo;

  /// Increment to apply a changed value_wo.
  late final pulumi.Output<int?> valueWoVersion;

  /// Creates a new [FunctionVariable].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FunctionVariable]. {@macro pulumi_index_function_variable_function_variable_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FunctionVariable(
    String name, {
    FunctionVariableArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/functionVariable:FunctionVariable',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['value', 'valueWo'],
       ) {
    createdAt = registerOutput<String>('createdAt');
    functionId = registerOutput<String>('functionId');
    key = registerOutput<String>('key');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<bool?>('secret');
    updatedAt = registerOutput<String>('updatedAt');
    value = registerOutput<String?>('value', isSecret: true);
    valueWo = registerOutput<String?>('valueWo', isSecret: true);
    valueWoVersion = registerOutput<int?>('valueWoVersion');
  }

  /// Gets an existing [FunctionVariable] resource's state with the given [name] and [id].
  static FunctionVariable get(
    String name,
    pulumi.Input<String> id, {
    FunctionVariableState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return FunctionVariable._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  FunctionVariable._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/functionVariable:FunctionVariable',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    functionId = registerOutput<String>('functionId');
    key = registerOutput<String>('key');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<bool?>('secret');
    updatedAt = registerOutput<String>('updatedAt');
    value = registerOutput<String?>('value', isSecret: true);
    valueWo = registerOutput<String?>('valueWo', isSecret: true);
    valueWoVersion = registerOutput<int?>('valueWoVersion');
  }

  /// Creates a typed reference to an existing [FunctionVariable] resource.
  FunctionVariable.reference(String urn)
    : super(
        'appwrite:index/functionVariable:FunctionVariable',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['value', 'valueWo'],
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    functionId = registerOutput<String>('functionId');
    key = registerOutput<String>('key');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<bool?>('secret');
    updatedAt = registerOutput<String>('updatedAt');
    value = registerOutput<String?>('value', isSecret: true);
    valueWo = registerOutput<String?>('valueWo', isSecret: true);
    valueWoVersion = registerOutput<int?>('valueWoVersion');
  }
}
