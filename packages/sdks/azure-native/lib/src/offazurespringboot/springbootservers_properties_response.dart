// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_response.dart';

/// The springbootservers resource definition.
class const SpringbootserversPropertiesResponse({
  /// The list of errors.
  final pulumi.Input<List<ErrorResponse>?>? errors,

  /// The alternative FQDN or IP addresses to discover for this server
  final pulumi.Input<List<String>?>? fqdnAndIpAddressList,

  /// Resource labels
  final pulumi.Input<Map<String, String>?>? labels,

  /// The machine Id from ARM
  final pulumi.Input<String?>? machineArmId,

  /// Target server port for remote login
  final pulumi.Input<int?>? port,

  /// The resource provisioning state.
  final pulumi.Input<String?>? provisioningState,

  /// Server is the target server name or ip address to discover of SpringBootServer.
  required final pulumi.Input<String> server,

  /// The total number of spring boot apps been discovered
  final pulumi.Input<int?>? springBootApps,

  /// The total number of apps been discovered
  final pulumi.Input<int?>? totalApps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<ErrorResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'fqdnAndIpAddressList': ?fqdnAndIpAddressList,
      'labels': ?labels,
      'machineArmId': ?machineArmId,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'server': server,
      'springBootApps': ?springBootApps,
      'totalApps': ?totalApps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ErrorResponse.fromMap),
      ),
      fqdnAndIpAddressList: pulumi.decodeOptionalInput(
        map['fqdnAndIpAddressList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineArmId: pulumi.decodeOptionalInput(
        map['machineArmId'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      springBootApps: pulumi.decodeOptionalInput(
        map['springBootApps'],
        pulumi.decodeInt,
      ),
      totalApps: pulumi.decodeOptionalInput(map['totalApps'], pulumi.decodeInt),
    );
  }
}
