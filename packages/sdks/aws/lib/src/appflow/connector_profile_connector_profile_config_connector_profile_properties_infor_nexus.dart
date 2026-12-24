// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesInforNexus({
  /// Location of the Zendesk resource.
  required final pulumi.Input<String> instanceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceUrl': instanceUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceUrl: pulumi.decodeInput(map['instanceUrl'], pulumi.decodeString),
    );
  }
}
