// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_provider_parameter_response.dart';

/// The Object used to describe a Service Provider supported by Bot Service
class ServiceProviderPropertiesResponse {
  /// URL of Dev Portal
  final pulumi.Input<String> devPortalUrl;

  /// Display Name of the Service Provider
  final pulumi.Input<String> displayName;

  /// The URL of icon
  final pulumi.Input<String?>? iconUrl;

  /// Id for Service Provider
  final pulumi.Input<String> id;

  /// The list of parameters for the Service Provider
  final pulumi.Input<List<ServiceProviderParameterResponse>?>? parameters;

  /// Name of the Service Provider
  final pulumi.Input<String> serviceProviderName;

  /// Creates a new [ServiceProviderPropertiesResponse].
  /// [devPortalUrl] URL of Dev Portal
  /// [displayName] Display Name of the Service Provider
  /// [iconUrl] The URL of icon
  /// [id] Id for Service Provider
  /// [parameters] The list of parameters for the Service Provider
  /// [serviceProviderName] Name of the Service Provider
  new({
    required this.devPortalUrl,
    required this.displayName,
    pulumi.Input<String?>? iconUrl,
    required this.id,
    this.parameters,
    required this.serviceProviderName,
  }) : iconUrl = iconUrl ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devPortalUrl': devPortalUrl,
      'displayName': displayName,
      'iconUrl': ?iconUrl,
      'id': id,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceProviderParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceProviderParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceProviderName': serviceProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devPortalUrl: pulumi.decodeInput(
        map['devPortalUrl'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      iconUrl: pulumi.decodeOptionalInput(map['iconUrl'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceProviderParameterResponse.fromMap,
        ),
      ),
      serviceProviderName: pulumi.decodeInput(
        map['serviceProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
