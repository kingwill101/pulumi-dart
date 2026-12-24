// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_setting_parameter.dart';

/// Properties for a Connection Setting Item
class ConnectionSettingProperties {
  /// Client Id associated with the Connection Setting.
  final pulumi.Input<String?>? clientId;

  /// Client Secret associated with the Connection Setting
  final pulumi.Input<String?>? clientSecret;

  /// Id of the Connection Setting.
  final pulumi.Input<String?>? id;

  /// Name of the Connection Setting.
  final pulumi.Input<String?>? name;

  /// Service Provider Parameters associated with the Connection Setting
  final pulumi.Input<List<ConnectionSettingParameter>?>? parameters;

  /// Provisioning state of the resource
  final pulumi.Input<String?>? provisioningState;

  /// Scopes associated with the Connection Setting
  final pulumi.Input<String?>? scopes;

  /// Service Provider Display Name associated with the Connection Setting
  final pulumi.Input<String?>? serviceProviderDisplayName;

  /// Service Provider Id associated with the Connection Setting
  final pulumi.Input<String?>? serviceProviderId;

  /// Creates a new [ConnectionSettingProperties].
  /// [clientId] Client Id associated with the Connection Setting.
  /// [clientSecret] Client Secret associated with the Connection Setting
  /// [id] Id of the Connection Setting.
  /// [name] Name of the Connection Setting.
  /// [parameters] Service Provider Parameters associated with the Connection Setting
  /// [provisioningState] Provisioning state of the resource
  /// [scopes] Scopes associated with the Connection Setting
  /// [serviceProviderDisplayName] Service Provider Display Name associated with the Connection Setting
  /// [serviceProviderId] Service Provider Id associated with the Connection Setting
  new({
    this.clientId,
    this.clientSecret,
    this.id,
    this.name,
    this.parameters,
    this.provisioningState,
    pulumi.Input<String?>? scopes,
    this.serviceProviderDisplayName,
    this.serviceProviderId,
  }) : scopes = scopes ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'id': ?id,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionSettingParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionSettingParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': ?provisioningState,
      'scopes': ?scopes,
      'serviceProviderDisplayName': ?serviceProviderDisplayName,
      'serviceProviderId': ?serviceProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectionSettingParameter.fromMap),
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(map['scopes'], pulumi.decodeString),
      serviceProviderDisplayName: pulumi.decodeOptionalInput(
        map['serviceProviderDisplayName'],
        pulumi.decodeString,
      ),
      serviceProviderId: pulumi.decodeOptionalInput(
        map['serviceProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
