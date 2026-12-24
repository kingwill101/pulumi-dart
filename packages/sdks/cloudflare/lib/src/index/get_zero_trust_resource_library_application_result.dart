// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_resource_library_application_filter.dart';

/// Result data returned by getZeroTrustResourceLibraryApplication.
class const GetZeroTrustResourceLibraryApplicationResult({
  final String? accountId,

  /// Confidence score for the application. Returns -1 when no score is available.
  final double? applicationConfidenceScore,

  /// Returns the score composition breakdown for the application.
  final String? applicationScoreComposition,

  /// Returns the application source.
  final String? applicationSource,

  /// Returns the application type.
  final String? applicationType,

  /// Returns the application type description.
  final String? applicationTypeDescription,

  /// Numeric identifier for an application category.
  final int? categoryId,

  /// Returns the application creation time.
  final String? createdAt,
  final GetZeroTrustResourceLibraryApplicationFilter? filter,

  /// GenAI score for the application. Returns -1 when no score is available.
  final double? genAiScore,

  /// Hostnames matched by the application.
  final List<String>? hostnames,

  /// Human-readable identifier for the application.
  final String? humanId,

  /// Numeric identifier for the application.
  final int? id,

  /// IP subnets for this application. Custom application create and update requests accept IPv4 prefix lengths /8 through /32 and IPv6 prefix lengths /32 through /128.
  final List<String>? ipSubnets,

  /// Application name.
  final String? name,

  /// Ports matched by the application, in `protocol/port` or inclusive `protocol/start-end` format (for example, `tcp/443` or `udp/10000-20000`). TCP and UDP ports must be between 0 and 65535.
  final List<String>? portProtocols,

  /// Support domains matched by the application.
  final List<String>? supportDomains,

  /// Cloudflare products that support this application.
  final List<String>? supporteds,

  /// Returns the application update time.
  final String? updatedAt,

  /// Returns the application version.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'applicationConfidenceScore': ?applicationConfidenceScore,
      'applicationScoreComposition': ?applicationScoreComposition,
      'applicationSource': ?applicationSource,
      'applicationType': ?applicationType,
      'applicationTypeDescription': ?applicationTypeDescription,
      'categoryId': ?categoryId,
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'genAiScore': ?genAiScore,
      'hostnames': ?hostnames,
      'humanId': ?humanId,
      'id': ?id,
      'ipSubnets': ?ipSubnets,
      'name': ?name,
      'portProtocols': ?portProtocols,
      'supportDomains': ?supportDomains,
      'supporteds': ?supporteds,
      'updatedAt': ?updatedAt,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      applicationConfidenceScore: pulumi.decodeOptional(
        map['applicationConfidenceScore'],
        pulumi.decodeNumber,
      ),
      applicationScoreComposition: pulumi.decodeOptional(
        map['applicationScoreComposition'],
        pulumi.decodeString,
      ),
      applicationSource: pulumi.decodeOptional(
        map['applicationSource'],
        pulumi.decodeString,
      ),
      applicationType: pulumi.decodeOptional(
        map['applicationType'],
        pulumi.decodeString,
      ),
      applicationTypeDescription: pulumi.decodeOptional(
        map['applicationTypeDescription'],
        pulumi.decodeString,
      ),
      categoryId: pulumi.decodeOptional(map['categoryId'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustResourceLibraryApplicationFilter.fromMap,
      ),
      genAiScore: pulumi.decodeOptional(map['genAiScore'], pulumi.decodeNumber),
      hostnames: pulumi.decodeOptional(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      humanId: pulumi.decodeOptional(map['humanId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      ipSubnets: pulumi.decodeOptional(
        map['ipSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      portProtocols: pulumi.decodeOptional(
        map['portProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportDomains: pulumi.decodeOptional(
        map['supportDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supporteds: pulumi.decodeOptional(
        map['supporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
