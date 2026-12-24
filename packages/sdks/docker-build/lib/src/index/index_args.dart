// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry.dart';

/// {@template pulumi_index_index_args_doc}
/// The set of arguments for Index.
/// {@endtemplate}
/// {@macro pulumi_index_index_args_doc}
class IndexArgs {
  /// If true, push the index to the target registry.
  ///
  /// Defaults to `true`.
  final pulumi.Input<bool?>? push;

  /// Authentication for the registry where the tagged index will be pushed.
  ///
  /// Credentials can also be included with the provider's configuration.
  final pulumi.Input<Registry?>? registry;

  /// Existing images to include in the index.
  final pulumi.Input<List<String>> sources;

  /// The tag to apply to the index.
  final pulumi.Input<String> tag;

  /// Creates a new [IndexArgs].
  /// [push] If true, push the index to the target registry.
  /// [registry] Authentication for the registry where the tagged index will be pushed.
  /// [sources] Existing images to include in the index.
  /// [tag] The tag to apply to the index.
  new({
    pulumi.Input<bool?>? push,
    this.registry,
    required this.sources,
    required this.tag,
  }) : push = push ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'push': ?push,
      'registry':
          ?pulumi.Input.mapOptionalInputValue<Registry, Map<String, dynamic>>(
            registry,
            (value) => value.toMap(),
          ),
      'sources': sources,
      'tag': tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      push: pulumi.decodeOptionalInput(map['push'], pulumi.decodeBool),
      registry: pulumi.decodeOptionalObjectInput(
        map['registry'],
        Registry.fromMap,
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
