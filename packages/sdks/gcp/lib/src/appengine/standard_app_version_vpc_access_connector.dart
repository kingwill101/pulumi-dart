// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StandardAppVersionVpcAccessConnector({
  /// The egress setting for the connector, controlling what traffic is diverted through it.
  final pulumi.Input<String?>? egressSetting,

  /// Full Serverless VPC Access Connector name e.g. /projects/my-project/locations/us-central1/connectors/c1.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'egressSetting': ?egressSetting, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressSetting: pulumi.decodeOptionalInput(
        map['egressSetting'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
