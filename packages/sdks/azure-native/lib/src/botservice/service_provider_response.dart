// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_provider_properties_response.dart';

/// Service Provider Definition
class const ServiceProviderResponse({
  /// The Properties of a Service Provider Object
  final pulumi.Input<ServiceProviderPropertiesResponse?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceProviderPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ServiceProviderPropertiesResponse.fromMap,
      ),
    );
  }
}
