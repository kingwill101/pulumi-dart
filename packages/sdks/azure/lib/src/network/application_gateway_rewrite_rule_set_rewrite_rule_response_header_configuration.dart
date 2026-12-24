// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayRewriteRuleSetRewriteRuleResponseHeaderConfiguration({
  /// Header name of the header configuration.
  required final pulumi.Input<String> headerName,

  /// Header value of the header configuration. To delete a response header set this property to an empty string.
  required final pulumi.Input<String> headerValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerName': headerName,
      'headerValue': headerValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      headerValue: pulumi.decodeInput(map['headerValue'], pulumi.decodeString),
    );
  }
}
