// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_pub_sub_expressions_response.dart';

/// A condition for determining whether a Pub/Sub should be triggered.
class const GooglePrivacyDlpV2DataProfilePubSubConditionResponse({
  /// An expression.
  required final pulumi.Input<GooglePrivacyDlpV2PubSubExpressionsResponse>
  expressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressions':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2PubSubExpressionsResponse,
            Map<String, dynamic>
          >(expressions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressions: pulumi.decodeObjectInput(
        map['expressions'],
        GooglePrivacyDlpV2PubSubExpressionsResponse.fromMap,
      ),
    );
  }
}
