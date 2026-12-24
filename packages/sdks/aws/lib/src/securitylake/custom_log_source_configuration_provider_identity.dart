// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomLogSourceConfigurationProviderIdentity({
  /// The external ID used to estalish trust relationship with the AWS identity.
  required final pulumi.Input<String> externalId,

  /// The AWS identity principal.
  required final pulumi.Input<String> principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'externalId': externalId, 'principal': principal};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalId: pulumi.decodeInput(map['externalId'], pulumi.decodeString),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
    );
  }
}
