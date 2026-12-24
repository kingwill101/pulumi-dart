// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDestinationFlowConfigDestinationConnectorPropertiesCustomerProfiles({
  /// Unique name of the Amazon Connect Customer Profiles domain.
  required final pulumi.Input<String> domainName,

  /// Object specified in the Amazon Connect Customer Profiles flow destination.
  final pulumi.Input<String?>? objectTypeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'objectTypeName': ?objectTypeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      objectTypeName: pulumi.decodeOptionalInput(
        map['objectTypeName'],
        pulumi.decodeString,
      ),
    );
  }
}
