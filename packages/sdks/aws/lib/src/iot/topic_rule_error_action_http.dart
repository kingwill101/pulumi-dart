// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_rule_error_action_http_http_header.dart';

class const TopicRuleErrorActionHttp({
  /// The HTTPS URL used to verify ownership of `url`.
  final pulumi.Input<String?>? confirmationUrl,

  /// Custom HTTP header IoT Core should send. It is possible to define more than one custom header.
  final pulumi.Input<List<TopicRuleErrorActionHttpHttpHeader>?>? httpHeaders,

  /// The HTTPS URL.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confirmationUrl': ?confirmationUrl,
      'httpHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopicRuleErrorActionHttpHttpHeader>,
            List<Map<String, dynamic>>
          >(
            httpHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  TopicRuleErrorActionHttpHttpHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confirmationUrl: pulumi.decodeOptionalInput(
        map['confirmationUrl'],
        pulumi.decodeString,
      ),
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          TopicRuleErrorActionHttpHttpHeader.fromMap,
        ),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
