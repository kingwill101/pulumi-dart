// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerDefaultActionRedirect({
  /// Hostname. This component is not percent-encoded. The hostname can contain `#{host}`. Defaults to `#{host}`.
  final pulumi.Input<String?>? host,

  /// Absolute path, starting with the leading "/". This component is not percent-encoded. The path can contain #{host}, #{path}, and #{port}. Defaults to `/#{path}`.
  final pulumi.Input<String?>? path,

  /// Port. Specify a value from `1` to `65535` or `#{port}`. Defaults to `#{port}`.
  final pulumi.Input<String?>? port,

  /// Protocol. Valid values are `HTTP`, `HTTPS`, or `#{protocol}`. Defaults to `#{protocol}`.
  final pulumi.Input<String?>? protocol,

  /// Query parameters, URL-encoded when necessary, but not percent-encoded. Do not include the leading "?". Defaults to `#{query}`.
  final pulumi.Input<String?>? query,

  /// HTTP redirect code. The redirect is either permanent (`HTTP_301`) or temporary (`HTTP_302`).
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': ?host,
      'path': ?path,
      'port': ?port,
      'protocol': ?protocol,
      'query': ?query,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}
