// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_gateway_reference_response.dart';

class const ConnectionGatewayDefinitionResponseProperties({
  /// The URI of the backend
  final pulumi.Input<String?>? backendUri,

  /// The gateway installation reference
  final pulumi.Input<ConnectionGatewayReferenceResponse?>?
  connectionGatewayInstallation,

  /// The gateway admin
  final pulumi.Input<List<String>?>? contactInformation,

  /// The gateway description
  final pulumi.Input<String?>? description,

  /// The gateway display name
  final pulumi.Input<String?>? displayName,

  /// The machine name of the gateway
  final pulumi.Input<String?>? machineName,

  /// The gateway status
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendUri': ?backendUri,
      'connectionGatewayInstallation':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionGatewayReferenceResponse,
            Map<String, dynamic>
          >(connectionGatewayInstallation, (value) => value.toMap()),
      'contactInformation': ?contactInformation,
      'description': ?description,
      'displayName': ?displayName,
      'machineName': ?machineName,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendUri: pulumi.decodeOptionalInput(
        map['backendUri'],
        pulumi.decodeString,
      ),
      connectionGatewayInstallation: pulumi.decodeOptionalObjectInput(
        map['connectionGatewayInstallation'],
        ConnectionGatewayReferenceResponse.fromMap,
      ),
      contactInformation: pulumi.decodeOptionalInput(
        map['contactInformation'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeOptionalInput(
        map['machineName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
