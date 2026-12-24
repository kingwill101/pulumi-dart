// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider_registration_properties.dart';

/// {@template pulumi_providerhub_provider_registration_args_doc}
/// The set of arguments for ProviderRegistration.
/// {@endtemplate}
/// {@macro pulumi_providerhub_provider_registration_args_doc}
class ProviderRegistrationArgs {
  /// Provider registration kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final pulumi.Input<dynamic>? kind;
  final pulumi.Input<ProviderRegistrationProperties?>? properties;

  /// The name of the resource provider hosted within ProviderHub.
  final pulumi.Input<String?>? providerNamespace;

  /// Creates a new [ProviderRegistrationArgs].
  /// [kind] Provider registration kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  /// [properties] Optional.
  /// [providerNamespace] The name of the resource provider hosted within ProviderHub.
  new({pulumi.Input<dynamic>? kind, this.properties, this.providerNamespace})
    : kind = kind ?? pulumi.Input.fromValue('Managed');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderRegistrationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerNamespace': ?providerNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ProviderRegistrationProperties.fromMap,
      ),
      providerNamespace: pulumi.decodeOptionalInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
