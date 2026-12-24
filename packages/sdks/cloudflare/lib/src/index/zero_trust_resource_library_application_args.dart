// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_resource_library_application_zero_trust_resource_library_application_args_doc}
/// The set of arguments for ZeroTrustResourceLibraryApplication.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_resource_library_application_zero_trust_resource_library_application_args_doc}
class const ZeroTrustResourceLibraryApplicationArgs({
  required final pulumi.Input<String> accountId,

  /// Numeric identifier for an application category.
  final pulumi.Input<int?>? categoryId,

  /// Hostnames matched by the application.
  final pulumi.Input<List<String>?>? hostnames,

  /// Human-readable identifier for the application.
  final pulumi.Input<String?>? humanId,

  /// IP subnets for this application. Custom application create and update requests accept IPv4 prefix lengths /8 through /32 and IPv6 prefix lengths /32 through /128.
  final pulumi.Input<List<String>?>? ipSubnets,

  /// Application name.
  final pulumi.Input<String?>? name,

  /// Ports matched by the application, in `protocol/port` or inclusive `protocol/start-end` format (for example, `tcp/443` or `udp/10000-20000`). TCP and UDP ports must be between 0 and 65535.
  final pulumi.Input<List<String>?>? portProtocols,

  /// Support domains matched by the application.
  final pulumi.Input<List<String>?>? supportDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'categoryId': ?categoryId,
      'hostnames': ?hostnames,
      'humanId': ?humanId,
      'ipSubnets': ?ipSubnets,
      'name': ?name,
      'portProtocols': ?portProtocols,
      'supportDomains': ?supportDomains,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      categoryId: pulumi.decodeOptionalInput(
        map['categoryId'],
        pulumi.decodeInt,
      ),
      hostnames: pulumi.decodeOptionalInput(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      humanId: pulumi.decodeOptionalInput(map['humanId'], pulumi.decodeString),
      ipSubnets: pulumi.decodeOptionalInput(
        map['ipSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      portProtocols: pulumi.decodeOptionalInput(
        map['portProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportDomains: pulumi.decodeOptionalInput(
        map['supportDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
