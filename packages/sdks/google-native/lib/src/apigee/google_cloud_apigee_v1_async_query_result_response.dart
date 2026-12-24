// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudApigeeV1AsyncQueryResultResponse({
  /// Query result will be unaccessable after this time.
  required final pulumi.Input<String> expires,

  /// Self link of the query results. Example: `/organizations/myorg/environments/myenv/queries/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd/result` or following format if query is running at host level: `/organizations/myorg/hostQueries/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd/result`
  required final pulumi.Input<String> self,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expires': expires, 'self': self};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expires: pulumi.decodeInput(map['expires'], pulumi.decodeString),
      self: pulumi.decodeInput(map['self'], pulumi.decodeString),
    );
  }
}
