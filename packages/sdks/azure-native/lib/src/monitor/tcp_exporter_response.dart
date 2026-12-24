// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Base exporter using TCP as transport protocol.
class const TcpExporterResponse({
  /// TCP url to export.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(url: pulumi.decodeInput(map['url'], pulumi.decodeString));
  }
}
