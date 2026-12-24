// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_selector_attributes_patch.dart';
import 'label_selector_attributes_patch.dart';

/// ResourceAttributes includes the authorization attributes available for resource requests to the Authorizer interface
class const ResourceAttributesPatch({
  /// fieldSelector describes the limitation on access based on field.  It can only limit access, not broaden it.
  final pulumi.Input<FieldSelectorAttributesPatch?>? fieldSelector,

  /// group is the API Group of the Resource.  "*" means all.
  final pulumi.Input<String?>? group,

  /// labelSelector describes the limitation on access based on labels.  It can only limit access, not broaden it.
  final pulumi.Input<LabelSelectorAttributesPatch?>? labelSelector,

  /// name is the name of the resource being requested for a "get" or deleted for a "delete". "" (empty) means all.
  final pulumi.Input<String?>? name,

  /// namespace is the namespace of the action being requested.  Currently, there is no distinction between no namespace and all namespaces "" (empty) is defaulted for LocalSubjectAccessReviews "" (empty) is empty for cluster-scoped resources "" (empty) means "all" for namespace scoped resources from a SubjectAccessReview or SelfSubjectAccessReview
  final pulumi.Input<String?>? namespace,

  /// resource is one of the existing resource types.  "*" means all.
  final pulumi.Input<String?>? resource,

  /// subresource is one of the existing resource types.  "" means none.
  final pulumi.Input<String?>? subresource,

  /// verb is a kubernetes resource API verb, like: get, list, watch, create, update, delete, proxy.  "*" means all.
  final pulumi.Input<String?>? verb,

  /// version is the API Version of the Resource.  "*" means all.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldSelector':
          ?pulumi.Input.mapOptionalInputValue<
            FieldSelectorAttributesPatch,
            Map<String, dynamic>
          >(fieldSelector, (value) => value.toMap()),
      'group': ?group,
      'labelSelector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorAttributesPatch,
            Map<String, dynamic>
          >(labelSelector, (value) => value.toMap()),
      'name': ?name,
      'namespace': ?namespace,
      'resource': ?resource,
      'subresource': ?subresource,
      'verb': ?verb,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldSelector: pulumi.decodeOptionalObjectInput(
        map['fieldSelector'],
        FieldSelectorAttributesPatch.fromMap,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      labelSelector: pulumi.decodeOptionalObjectInput(
        map['labelSelector'],
        LabelSelectorAttributesPatch.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      subresource: pulumi.decodeOptionalInput(
        map['subresource'],
        pulumi.decodeString,
      ),
      verb: pulumi.decodeOptionalInput(map['verb'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
