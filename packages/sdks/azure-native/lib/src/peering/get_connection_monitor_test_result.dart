// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConnectionMonitorTest.
class const GetConnectionMonitorTestResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Connection Monitor test destination
  final String? destination,

  /// The Connection Monitor test destination port
  final int? destinationPort,

  /// The ID of the resource.
  final String? id,

  /// The flag that indicates if the Connection Monitor test is successful or not.
  final bool? isTestSuccessful,

  /// The name of the resource.
  final String? name,

  /// The path representing the Connection Monitor test.
  final List<String>? path,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The Connection Monitor test source agent
  final String? sourceAgent,

  /// The Connection Monitor test frequency in seconds
  final int? testFrequencyInSec,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'destination': ?destination,
      'destinationPort': ?destinationPort,
      'id': ?id,
      'isTestSuccessful': ?isTestSuccessful,
      'name': ?name,
      'path': ?path,
      'provisioningState': ?provisioningState,
      'sourceAgent': ?sourceAgent,
      'testFrequencyInSec': ?testFrequencyInSec,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptional(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeOptional(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isTestSuccessful: pulumi.decodeOptional(
        map['isTestSuccessful'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptional(
        map['path'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceAgent: pulumi.decodeOptional(
        map['sourceAgent'],
        pulumi.decodeString,
      ),
      testFrequencyInSec: pulumi.decodeOptional(
        map['testFrequencyInSec'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
