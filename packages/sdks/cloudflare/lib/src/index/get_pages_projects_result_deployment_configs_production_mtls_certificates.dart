// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultDeploymentConfigsProductionMtlsCertificates({
  required final pulumi.Input<String> certificateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateId': certificateId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
    );
  }
}
