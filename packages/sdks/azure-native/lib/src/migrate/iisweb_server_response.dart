// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'operating_system_details_response.dart';

/// IISWeb server.
class const IISWebServerResponse({
  /// Gets or sets the display name.
  final pulumi.Input<String?>? displayName,

  /// Gets or sets list of ip addresses.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// Gets or sets the list of machines.
  final pulumi.Input<List<String>?>? machines,
  final pulumi.Input<OperatingSystemDetailsResponse?>? operatingSystemDetails,

  /// Gets or sets the server root configuration location.
  final pulumi.Input<String?>? rootConfigurationLocation,

  /// Gets or sets the run as account id.
  final pulumi.Input<String?>? runAsAccountId,

  /// Gets or sets the server FQDN.
  final pulumi.Input<String?>? serverFqdn,

  /// Gets or sets the web server id.
  final pulumi.Input<String?>? serverId,

  /// Gets or sets the web server name.
  final pulumi.Input<String?>? serverName,

  /// Gets or sets the server version.
  final pulumi.Input<String?>? version,

  /// Gets or sets the list of web applications.
  final pulumi.Input<List<String>?>? webApplications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'ipAddresses': ?ipAddresses,
      'machines': ?machines,
      'operatingSystemDetails':
          ?pulumi.Input.mapOptionalInputValue<
            OperatingSystemDetailsResponse,
            Map<String, dynamic>
          >(operatingSystemDetails, (value) => value.toMap()),
      'rootConfigurationLocation': ?rootConfigurationLocation,
      'runAsAccountId': ?runAsAccountId,
      'serverFqdn': ?serverFqdn,
      'serverId': ?serverId,
      'serverName': ?serverName,
      'version': ?version,
      'webApplications': ?webApplications,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      machines: pulumi.decodeOptionalInput(
        map['machines'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      operatingSystemDetails: pulumi.decodeOptionalObjectInput(
        map['operatingSystemDetails'],
        OperatingSystemDetailsResponse.fromMap,
      ),
      rootConfigurationLocation: pulumi.decodeOptionalInput(
        map['rootConfigurationLocation'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      serverFqdn: pulumi.decodeOptionalInput(
        map['serverFqdn'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      webApplications: pulumi.decodeOptionalInput(
        map['webApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
