// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_pub_sub_expressions.dart';

/// A condition for determining whether a Pub/Sub should be triggered.
class const GooglePrivacyDlpV2DataProfilePubSubCondition({
  /// An expression.
  final pulumi.Input<GooglePrivacyDlpV2PubSubExpressions?>? expressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressions':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2PubSubExpressions,
            Map<String, dynamic>
          >(expressions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressions: pulumi.decodeOptionalObjectInput(
        map['expressions'],
        GooglePrivacyDlpV2PubSubExpressions.fromMap,
      ),
    );
  }
}
