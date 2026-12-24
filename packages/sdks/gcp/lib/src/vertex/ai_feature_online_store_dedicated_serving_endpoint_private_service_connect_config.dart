// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiFeatureOnlineStoreDedicatedServingEndpointPrivateServiceConnectConfig({
  /// If set to true, customers will use private service connection to send request. Otherwise, the connection will set to public endpoint.
  required final pulumi.Input<bool> enablePrivateServiceConnect,

  /// A list of Projects from which the forwarding rule will target the service attachment.
  final pulumi.Input<List<String>?>? projectAllowlists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateServiceConnect': enablePrivateServiceConnect,
      'projectAllowlists': ?projectAllowlists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePrivateServiceConnect: pulumi.decodeInput(
        map['enablePrivateServiceConnect'],
        pulumi.decodeBool,
      ),
      projectAllowlists: pulumi.decodeOptionalInput(
        map['projectAllowlists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
