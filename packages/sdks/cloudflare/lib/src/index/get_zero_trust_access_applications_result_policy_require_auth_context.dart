// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyRequireAuthContext({
  /// The ACID of an Authentication context.
  required final pulumi.Input<String> acId,

  /// The ID of an Authentication context.
  required final pulumi.Input<String> id,

  /// The ID of your Azure identity provider.
  required final pulumi.Input<String> identityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acId': acId,
      'id': id,
      'identityProviderId': identityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acId: pulumi.decodeInput(map['acId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      identityProviderId: pulumi.decodeInput(
        map['identityProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
