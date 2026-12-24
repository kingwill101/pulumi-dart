// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../index/registry.dart';

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class ProviderArgs {
  /// The build daemon's address.
  final pulumi.Input<String?>? host;
  final pulumi.Input<List<Registry>?>? registries;

  /// Creates a new [ProviderArgs].
  /// [host] The build daemon's address.
  /// [registries] Optional.
  new({pulumi.Input<String?>? host, this.registries})
    : host = host ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'registries':
          ?pulumi.Input.mapOptionalInputValue<
            List<Registry>,
            List<Map<String, dynamic>>
          >(
            registries,
            (value) => pulumi.Input.encodeList<Registry, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      registries: pulumi.decodeOptionalInput(
        map['registries'],
        (value) => pulumi.decodeObjectList(value, Registry.fromMap),
      ),
    );
  }
}
