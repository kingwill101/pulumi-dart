// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_host_config_response.dart';

/// Describes the http configuration for external connectivity for this network.
class const HttpConfigResponse({
  /// description for routing.
  required final pulumi.Input<List<HttpHostConfigResponse>> hosts,

  /// http gateway config name.
  required final pulumi.Input<String> name,

  /// Specifies the port at which the service endpoint below needs to be exposed.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts':
          pulumi.Input.mapInputValue<
            List<HttpHostConfigResponse>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  HttpHostConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) =>
            pulumi.decodeObjectList(value, HttpHostConfigResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
