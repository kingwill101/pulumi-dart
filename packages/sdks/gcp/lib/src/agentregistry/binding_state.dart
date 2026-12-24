// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binding_auth_provider_binding.dart';
import 'binding_source.dart';
import 'binding_target.dart';

/// Input properties used for looking up and filtering Binding resources.
class const BindingState({
  /// The auth provider of the Binding.
  /// Structure is documented below.
  final pulumi.Input<BindingAuthProviderBinding?>? authProviderBinding,

  /// The name of the Binding.
  final pulumi.Input<String?>? bindingId,

  /// The timestamp when the resource was created.
  final pulumi.Input<String?>? createTime,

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
  final pulumi.Input<String?>? location,

  /// The resource name of the Binding.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The source of the Binding.
  /// Structure is documented below.
  final pulumi.Input<BindingSource?>? source,

  /// The target of the Binding.
  /// Structure is documented below.
  final pulumi.Input<BindingTarget?>? target,

  /// The timestamp when the resource was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authProviderBinding':
          ?pulumi.Input.mapOptionalInputValue<
            BindingAuthProviderBinding,
            Map<String, dynamic>
          >(authProviderBinding, (value) => value.toMap()),
      'bindingId': ?bindingId,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            BindingSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            BindingTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authProviderBinding: pulumi.decodeOptionalObjectInput(
        map['authProviderBinding'],
        BindingAuthProviderBinding.fromMap,
      ),
      bindingId: pulumi.decodeOptionalInput(
        map['bindingId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        BindingSource.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        BindingTarget.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
