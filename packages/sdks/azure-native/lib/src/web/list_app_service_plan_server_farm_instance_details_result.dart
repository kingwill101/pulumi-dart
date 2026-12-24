// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_farm_instance_response.dart';

/// Result data returned by listAppServicePlanServerFarmInstanceDetails.
class const ListAppServicePlanServerFarmInstanceDetailsResult({
  /// The total number of instances.
  final int? instanceCount,

  /// The list of server farm instances.
  final List<ServerFarmInstanceResponse>? instances,

  /// The server farm name.
  final String? serverFarmName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'instances': ?switch (instances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServerFarmInstanceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serverFarmName': ?serverFarmName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptional(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, ServerFarmInstanceResponse.fromMap),
      ),
      serverFarmName: pulumi.decodeOptional(
        map['serverFarmName'],
        pulumi.decodeString,
      ),
    );
  }
}
