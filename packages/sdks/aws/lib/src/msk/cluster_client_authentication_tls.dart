// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClientAuthenticationTls({
  /// List of ACM Certificate Authority ARNs.
  final pulumi.Input<List<String>?>? certificateAuthorityArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthorityArns': ?certificateAuthorityArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthorityArns: pulumi.decodeOptionalInput(
        map['certificateAuthorityArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
