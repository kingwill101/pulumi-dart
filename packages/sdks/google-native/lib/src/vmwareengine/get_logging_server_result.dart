// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLoggingServer.
class const GetLoggingServerResult({
  /// Creation time of this resource.
  final String? createTime,

  /// Fully-qualified domain name (FQDN) or IP Address of the logging server.
  final String? hostname,

  /// The resource name of this logging server. Resource names are schemeless URIs that follow the conventions in https://cloud.google.com/apis/design/resource_names. For example: `projects/my-project/locations/us-central1-a/privateClouds/my-cloud/loggingServers/my-logging-server`
  final String? name,

  /// Port number at which the logging server receives logs.
  final int? port,

  /// Protocol used by vCenter to send logs to a logging server.
  final String? protocol,

  /// The type of component that produces logs that will be forwarded to this logging server.
  final String? sourceType,

  /// System-generated unique identifier for the resource.
  final String? uid,

  /// Last update time of this resource.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'hostname': ?hostname,
      'name': ?name,
      'port': ?port,
      'protocol': ?protocol,
      'sourceType': ?sourceType,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
