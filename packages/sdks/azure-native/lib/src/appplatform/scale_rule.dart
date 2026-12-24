// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_scale_rule.dart';
import 'http_scale_rule.dart';
import 'queue_scale_rule.dart';
import 'tcp_scale_rule.dart';

/// Azure Spring Apps App Instance scaling rule.
class const ScaleRule({
  /// Azure Queue based scaling.
  final pulumi.Input<QueueScaleRule?>? azureQueue,

  /// Custom scale rule.
  final pulumi.Input<CustomScaleRule?>? custom,

  /// HTTP requests based scaling.
  final pulumi.Input<HttpScaleRule?>? http,

  /// Scale Rule Name
  final pulumi.Input<String?>? name,

  /// Tcp requests based scaling.
  final pulumi.Input<TcpScaleRule?>? tcp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureQueue':
          ?pulumi.Input.mapOptionalInputValue<
            QueueScaleRule,
            Map<String, dynamic>
          >(azureQueue, (value) => value.toMap()),
      'custom':
          ?pulumi.Input.mapOptionalInputValue<
            CustomScaleRule,
            Map<String, dynamic>
          >(custom, (value) => value.toMap()),
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            HttpScaleRule,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
      'name': ?name,
      'tcp':
          ?pulumi.Input.mapOptionalInputValue<
            TcpScaleRule,
            Map<String, dynamic>
          >(tcp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureQueue: pulumi.decodeOptionalObjectInput(
        map['azureQueue'],
        QueueScaleRule.fromMap,
      ),
      custom: pulumi.decodeOptionalObjectInput(
        map['custom'],
        CustomScaleRule.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        HttpScaleRule.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tcp: pulumi.decodeOptionalObjectInput(map['tcp'], TcpScaleRule.fromMap),
    );
  }
}
