// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CustomResourceDefinitionNames indicates the names to serve this CustomResourceDefinition
class const CustomResourceDefinitionNamesPatchApiextensionsK8sIoV1beta1({
  /// categories is a list of grouped resources this custom resource belongs to (e.g. 'all'). This is published in API discovery documents, and used by clients to support invocations like `kubectl get all`.
  final pulumi.Input<List<String>?>? categories,

  /// kind is the serialized kind of the resource. It is normally CamelCase and singular. Custom resource instances will use this value as the `kind` attribute in API calls.
  final pulumi.Input<String?>? kind,

  /// listKind is the serialized kind of the list for this resource. Defaults to "`kind`List".
  final pulumi.Input<String?>? listKind,

  /// plural is the plural name of the resource to serve. The custom resources are served under `/apis/&lt;group&gt;/&lt;version&gt;/.../&lt;plural&gt;`. Must match the name of the CustomResourceDefinition (in the form `&lt;names.plural&gt;.&lt;group&gt;`). Must be all lowercase.
  final pulumi.Input<String?>? plural,

  /// shortNames are short names for the resource, exposed in API discovery documents, and used by clients to support invocations like `kubectl get &lt;shortname&gt;`. It must be all lowercase.
  final pulumi.Input<List<String>?>? shortNames,

  /// singular is the singular name of the resource. It must be all lowercase. Defaults to lowercased `kind`.
  final pulumi.Input<String?>? singular,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories': ?categories,
      'kind': ?kind,
      'listKind': ?listKind,
      'plural': ?plural,
      'shortNames': ?shortNames,
      'singular': ?singular,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      listKind: pulumi.decodeOptionalInput(
        map['listKind'],
        pulumi.decodeString,
      ),
      plural: pulumi.decodeOptionalInput(map['plural'], pulumi.decodeString),
      shortNames: pulumi.decodeOptionalInput(
        map['shortNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      singular: pulumi.decodeOptionalInput(
        map['singular'],
        pulumi.decodeString,
      ),
    );
  }
}
