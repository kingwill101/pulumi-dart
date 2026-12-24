// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_settings_appengine_v1beta.dart';

/// {@template pulumi_appengine_v1beta_domain_mapping_appengine_v1beta_args_doc}
/// The set of arguments for DomainMapping.
/// {@endtemplate}
/// {@macro pulumi_appengine_v1beta_domain_mapping_appengine_v1beta_args_doc}
class const DomainMappingAppengineV1betaArgs({
  required final pulumi.Input<String> appId,

  /// Relative name of the domain serving the application. Example: example.com.
  final pulumi.Input<String?>? id,

  /// Whether the domain creation should override any existing mappings for this domain. By default, overrides are rejected.
  final pulumi.Input<String?>? overrideStrategy,

  /// SSL configuration for this domain. If unconfigured, this domain will not serve with SSL.
  final pulumi.Input<SslSettingsAppengineV1beta?>? sslSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'id': ?id,
      'overrideStrategy': ?overrideStrategy,
      'sslSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SslSettingsAppengineV1beta,
            Map<String, dynamic>
          >(sslSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      overrideStrategy: pulumi.decodeOptionalInput(
        map['overrideStrategy'],
        pulumi.decodeString,
      ),
      sslSettings: pulumi.decodeOptionalObjectInput(
        map['sslSettings'],
        SslSettingsAppengineV1beta.fromMap,
      ),
    );
  }
}
