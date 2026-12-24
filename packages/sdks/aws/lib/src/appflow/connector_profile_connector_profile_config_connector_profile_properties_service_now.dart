import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesServiceNow({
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
