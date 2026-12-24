// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultTargetCriteriaIncludeTargetAttributes({
  required final pulumi.Input<List<String>> hostnames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostnames': hostnames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostnames: pulumi.decodeInput(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
