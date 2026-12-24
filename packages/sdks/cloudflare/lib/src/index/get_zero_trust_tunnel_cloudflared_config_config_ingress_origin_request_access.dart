// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustTunnelCloudflaredConfigConfigIngressOriginRequestAccess({
  /// Access applications that are allowed to reach this hostname for this Tunnel. Audience tags can be identified in the dashboard or via the List Access policies API.
  required final pulumi.Input<List<String>> audTags,

  /// Deny traffic that has not fulfilled Access authorization.
  required final pulumi.Input<bool> required,
  required final pulumi.Input<String> teamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audTags': audTags,
      'required': required,
      'teamName': teamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audTags: pulumi.decodeInput(
        map['audTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      teamName: pulumi.decodeInput(map['teamName'], pulumi.decodeString),
    );
  }
}
