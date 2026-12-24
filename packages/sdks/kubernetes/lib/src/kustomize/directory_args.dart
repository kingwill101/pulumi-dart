// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kustomize_v2_directory_args_doc}
/// The set of arguments for Directory.
/// {@endtemplate}
/// {@macro pulumi_kustomize_v2_directory_args_doc}
class const DirectoryArgs({
  /// The directory containing the kustomization to apply. The value can be a local directory or a folder in a
  /// git repository.
  /// Example: ./helloWorld
  /// Example: https://github.com/kubernetes-sigs/kustomize/tree/master/examples/helloWorld
  required final pulumi.Input<String> directory,

  /// The default namespace to apply to the resources. Defaults to the provider's namespace.
  final pulumi.Input<String?>? namespace,

  /// A prefix for the auto-generated resource names. Defaults to the name of the Directory resource. Example: A resource created with resourcePrefix="foo" would produce a resource named "foo:resourceName".
  final pulumi.Input<String?>? resourcePrefix,

  /// Indicates that child resources should skip the await logic. Defaults to `false`.
  final pulumi.Input<bool?>? skipAwait,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directory': directory,
      'namespace': ?namespace,
      'resourcePrefix': ?resourcePrefix,
      'skipAwait': ?skipAwait,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directory: pulumi.decodeInput(map['directory'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      resourcePrefix: pulumi.decodeOptionalInput(
        map['resourcePrefix'],
        pulumi.decodeString,
      ),
      skipAwait: pulumi.decodeOptionalInput(
        map['skipAwait'],
        pulumi.decodeBool,
      ),
    );
  }
}
