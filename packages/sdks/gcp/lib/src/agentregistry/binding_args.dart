// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binding_auth_provider_binding.dart';
import 'binding_source.dart';
import 'binding_target.dart';

/// {@template pulumi_agentregistry_binding_binding_args_doc}
/// The set of arguments for Binding.
/// {@endtemplate}
/// {@macro pulumi_agentregistry_binding_binding_args_doc}
class const BindingArgs({
  /// The auth provider of the Binding.
  /// Structure is documented below.
  required final pulumi.Input<BindingAuthProviderBinding> authProviderBinding,

  /// The name of the Binding.
  required final pulumi.Input<String> bindingId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the Binding.
  final pulumi.Input<String?>? description,

  /// User-defined display name for the Binding.
  final pulumi.Input<String?>? displayName,

  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The source of the Binding.
  /// Structure is documented below.
  final pulumi.Input<BindingSource?>? source,

  /// The target of the Binding.
  /// Structure is documented below.
  required final pulumi.Input<BindingTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authProviderBinding':
          pulumi.Input.mapInputValue<
            BindingAuthProviderBinding,
            Map<String, dynamic>
          >(authProviderBinding, (value) => value.toMap()),
      'bindingId': bindingId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'location': location,
      'project': ?project,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            BindingSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target': pulumi.Input.mapInputValue<BindingTarget, Map<String, dynamic>>(
        target,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authProviderBinding: pulumi.decodeObjectInput(
        map['authProviderBinding'],
        BindingAuthProviderBinding.fromMap,
      ),
      bindingId: pulumi.decodeInput(map['bindingId'], pulumi.decodeString),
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
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        BindingSource.fromMap,
      ),
      target: pulumi.decodeObjectInput(map['target'], BindingTarget.fromMap),
    );
  }
}
