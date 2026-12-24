// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Certificate
class const Certificate({
  /// The Amazon Resource Name (ARN) of the certificate.
  final pulumi.Input<String?>? certificateArn,

  /// &lt;p&gt;The Base64-encoded certificate data required to communicate with your cluster. Add this to the &lt;code&gt;certificate-authority-data&lt;/code&gt; section of the &lt;code&gt;kubeconfig&lt;/code&gt; file for your cluster.&lt;/p&gt;
  final pulumi.Input<String?>? data,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateArn': ?certificateArn, 'data': ?data};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
    );
  }
}
