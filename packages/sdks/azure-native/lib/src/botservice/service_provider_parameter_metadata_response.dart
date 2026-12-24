// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_provider_parameter_metadata_constraints_response.dart';

/// Meta data for the Service Provider
class const ServiceProviderParameterMetadataResponse({
  /// the constraints of the bot meta data.
  final pulumi.Input<ServiceProviderParameterMetadataConstraintsResponse?>?
  constraints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraints':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceProviderParameterMetadataConstraintsResponse,
            Map<String, dynamic>
          >(constraints, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraints: pulumi.decodeOptionalObjectInput(
        map['constraints'],
        ServiceProviderParameterMetadataConstraintsResponse.fromMap,
      ),
    );
  }
}
