// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_user_agent_user_agent_args_doc}
/// Arguments for userAgent.
/// {@endtemplate}
/// {@macro pulumi_index_user_agent_user_agent_args_doc}
class const UserAgentArgs({
  /// Comment describing any additional product details.
  required final pulumi.Input<String> comment,

  /// Product name.
  required final pulumi.Input<String> productName,

  /// Product version.
  required final pulumi.Input<String> productVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'productName': productName,
      'productVersion': productVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      productName: pulumi.decodeInput(map['productName'], pulumi.decodeString),
      productVersion: pulumi.decodeInput(
        map['productVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
