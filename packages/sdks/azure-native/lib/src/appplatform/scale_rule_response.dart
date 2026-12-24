// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_scale_rule_response.dart';
import 'http_scale_rule_response.dart';
import 'queue_scale_rule_response.dart';
import 'tcp_scale_rule_response.dart';

/// Azure Spring Apps App Instance scaling rule.
class const ScaleRuleResponse({
  /// Azure Queue based scaling.
  final pulumi.Input<QueueScaleRuleResponse?>? azureQueue,

  /// Custom scale rule.
  final pulumi.Input<CustomScaleRuleResponse?>? custom,

  /// HTTP requests based scaling.
  final pulumi.Input<HttpScaleRuleResponse?>? http,

  /// Scale Rule Name
  final pulumi.Input<String?>? name,

  /// Tcp requests based scaling.
  final pulumi.Input<TcpScaleRuleResponse?>? tcp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureQueue':
          ?pulumi.Input.mapOptionalInputValue<
            QueueScaleRuleResponse,
            Map<String, dynamic>
          >(azureQueue, (value) => value.toMap()),
      'custom':
          ?pulumi.Input.mapOptionalInputValue<
            CustomScaleRuleResponse,
            Map<String, dynamic>
          >(custom, (value) => value.toMap()),
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            HttpScaleRuleResponse,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'name': ?name,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            TcpScaleRuleResponse,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureQueue: pulumi.decodeOptionalObjectInput(
        map['azureQueue'],
        QueueScaleRuleResponse.fromMap,
      ),
      custom: pulumi.decodeOptionalObjectInput(
        map['custom'],
        CustomScaleRuleResponse.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        HttpScaleRuleResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tcp: pulumi.decodeOptionalObjectInput(
        map['tcp'],
        TcpScaleRuleResponse.fromMap,
      ),
    );
  }
}
