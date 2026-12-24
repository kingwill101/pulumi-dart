// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiSubscriptionKeyParameterName({
  /// The name of the HTTP Header which should be used for the Subscription Key.
  required final pulumi.Input<String> header,

  /// The name of the QueryString parameter which should be used for the Subscription Key.
  required final pulumi.Input<String> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'header': header, 'query': query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeInput(map['header'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
    );
  }
}
