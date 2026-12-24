// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_provider_parameter_metadata_response.dart';

/// Extra Parameters specific to each Service Provider
class const ServiceProviderParameterResponse({
  /// Default Name for the Service Provider
  required final pulumi.Input<String> default_,

  /// Description of the Service Provider
  required final pulumi.Input<String> description,

  /// Display Name of the Service Provider
  required final pulumi.Input<String> displayName,

  /// Help Url for the  Service Provider
  required final pulumi.Input<String> helpUrl,

  /// Meta data for the Service Provider
  required final pulumi.Input<ServiceProviderParameterMetadataResponse>
  metadata,

  /// Name of the Service Provider
  required final pulumi.Input<String> name,

  /// Type of the Service Provider
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': default_,
      'description': description,
      'displayName': displayName,
      'helpUrl': helpUrl,
      'metadata':
          pulumi.Input.mapInputValue<
            ServiceProviderParameterMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeInput(map['default'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      helpUrl: pulumi.decodeInput(map['helpUrl'], pulumi.decodeString),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        ServiceProviderParameterMetadataResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
