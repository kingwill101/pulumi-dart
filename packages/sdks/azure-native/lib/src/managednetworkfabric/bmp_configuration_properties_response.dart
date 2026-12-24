// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'station_connection_properties_response.dart';

/// BGP Monitoring Protocol (BMP) Configuration properties.
class BmpConfigurationPropertiesResponse {
  /// Export Policy for the BMP Configuration.
  final pulumi.Input<String?>? exportPolicy;

  /// Monitored Address Families for the BMP Configuration.
  final pulumi.Input<List<String>?>? monitoredAddressFamilies;

  /// The List of Network ID's that need to be monitored.
  final pulumi.Input<List<String>?>? monitoredNetworks;

  /// Scope resource ARM Identifier.
  final pulumi.Input<String?>? scopeResourceId;

  /// Enabling a station. Either True/False.
  final pulumi.Input<String?>? stationConfigurationState;

  /// Station Connection Mode.
  final pulumi.Input<String?>? stationConnectionMode;

  /// Station Connection Properties.
  final pulumi.Input<StationConnectionPropertiesResponse?>?
  stationConnectionProperties;

  /// IP Address of the station.
  final pulumi.Input<String?>? stationIp;

  /// Name of the station.
  final pulumi.Input<String?>? stationName;

  /// Network of the station
  final pulumi.Input<String?>? stationNetwork;

  /// Port of the station. Default value is 5000.
  final pulumi.Input<int?>? stationPort;

  /// Creates a new [BmpConfigurationPropertiesResponse].
  /// [exportPolicy] Export Policy for the BMP Configuration.
  /// [monitoredAddressFamilies] Monitored Address Families for the BMP Configuration.
  /// [monitoredNetworks] The List of Network ID's that need to be monitored.
  /// [scopeResourceId] Scope resource ARM Identifier.
  /// [stationConfigurationState] Enabling a station. Either True/False.
  /// [stationConnectionMode] Station Connection Mode.
  /// [stationConnectionProperties] Station Connection Properties.
  /// [stationIp] IP Address of the station.
  /// [stationName] Name of the station.
  /// [stationNetwork] Network of the station
  /// [stationPort] Port of the station. Default value is 5000.
  new({
    pulumi.Input<String?>? exportPolicy,
    this.monitoredAddressFamilies,
    this.monitoredNetworks,
    this.scopeResourceId,
    this.stationConfigurationState,
    this.stationConnectionMode,
    this.stationConnectionProperties,
    this.stationIp,
    this.stationName,
    this.stationNetwork,
    pulumi.Input<int?>? stationPort,
  }) : exportPolicy = exportPolicy ?? pulumi.Input.fromValue('All'),
       stationPort = stationPort ?? pulumi.Input.fromValue(5000);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportPolicy': ?exportPolicy,
      'monitoredAddressFamilies': ?monitoredAddressFamilies,
      'monitoredNetworks': ?monitoredNetworks,
      'scopeResourceId': ?scopeResourceId,
      'stationConfigurationState': ?stationConfigurationState,
      'stationConnectionMode': ?stationConnectionMode,
      'stationConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            StationConnectionPropertiesResponse,
            Map<String, dynamic>
          >(stationConnectionProperties, (value) => value.toMap()),
      'stationIp': ?stationIp,
      'stationName': ?stationName,
      'stationNetwork': ?stationNetwork,
      'stationPort': ?stationPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportPolicy: pulumi.decodeOptionalInput(
        map['exportPolicy'],
        pulumi.decodeString,
      ),
      monitoredAddressFamilies: pulumi.decodeOptionalInput(
        map['monitoredAddressFamilies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      monitoredNetworks: pulumi.decodeOptionalInput(
        map['monitoredNetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopeResourceId: pulumi.decodeOptionalInput(
        map['scopeResourceId'],
        pulumi.decodeString,
      ),
      stationConfigurationState: pulumi.decodeOptionalInput(
        map['stationConfigurationState'],
        pulumi.decodeString,
      ),
      stationConnectionMode: pulumi.decodeOptionalInput(
        map['stationConnectionMode'],
        pulumi.decodeString,
      ),
      stationConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['stationConnectionProperties'],
        StationConnectionPropertiesResponse.fromMap,
      ),
      stationIp: pulumi.decodeOptionalInput(
        map['stationIp'],
        pulumi.decodeString,
      ),
      stationName: pulumi.decodeOptionalInput(
        map['stationName'],
        pulumi.decodeString,
      ),
      stationNetwork: pulumi.decodeOptionalInput(
        map['stationNetwork'],
        pulumi.decodeString,
      ),
      stationPort: pulumi.decodeOptionalInput(
        map['stationPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
