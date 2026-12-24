// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_access_connector_egress_setting.dart';

/// VPC access connector specification.
class const VpcAccessConnector({
  /// The egress setting for the connector, controlling what traffic is diverted through it.
  final pulumi.Input<VpcAccessConnectorEgressSetting?>? egressSetting,

  /// Full Serverless VPC Access Connector name e.g. projects/my-project/locations/us-central1/connectors/c1.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressSetting':
          ?pulumi.Input.mapOptionalInputValue<
            VpcAccessConnectorEgressSetting,
            String
          >(egressSetting, (value) => value.wireValue),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressSetting: pulumi.decodeEnumOptionalInput(
        map['egressSetting'],
        VpcAccessConnectorEgressSetting.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
