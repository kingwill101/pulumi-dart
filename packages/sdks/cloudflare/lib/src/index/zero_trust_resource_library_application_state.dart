// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustResourceLibraryApplication resources.
class const ZeroTrustResourceLibraryApplicationState({
  final pulumi.Input<String?>? accountId,

  /// Confidence score for the application. Returns -1 when no score is available.
  final pulumi.Input<double?>? applicationConfidenceScore,

  /// Returns the score composition breakdown for the application.
  final pulumi.Input<String?>? applicationScoreComposition,

  /// Returns the application source.
  final pulumi.Input<String?>? applicationSource,

  /// Returns the application type.
  final pulumi.Input<String?>? applicationType,

  /// Returns the application type description.
  final pulumi.Input<String?>? applicationTypeDescription,

  /// Numeric identifier for an application category.
  final pulumi.Input<int?>? categoryId,

  /// Returns the application creation time.
  final pulumi.Input<String?>? createdAt,

  /// GenAI score for the application. Returns -1 when no score is available.
  final pulumi.Input<double?>? genAiScore,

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

  /// Cloudflare products that support this application.
  final pulumi.Input<List<String>?>? supporteds,

  /// Returns the application update time.
  final pulumi.Input<String?>? updatedAt,

  /// Returns the application version.
  final pulumi.Input<String?>? version,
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
      'genAiScore': ?genAiScore,
      'hostnames': ?hostnames,
      'humanId': ?humanId,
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      applicationConfidenceScore: pulumi.decodeOptionalInput(
        map['applicationConfidenceScore'],
        pulumi.decodeNumber,
      ),
      applicationScoreComposition: pulumi.decodeOptionalInput(
        map['applicationScoreComposition'],
        pulumi.decodeString,
      ),
      applicationSource: pulumi.decodeOptionalInput(
        map['applicationSource'],
        pulumi.decodeString,
      ),
      applicationType: pulumi.decodeOptionalInput(
        map['applicationType'],
        pulumi.decodeString,
      ),
      applicationTypeDescription: pulumi.decodeOptionalInput(
        map['applicationTypeDescription'],
        pulumi.decodeString,
      ),
      categoryId: pulumi.decodeOptionalInput(
        map['categoryId'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      genAiScore: pulumi.decodeOptionalInput(
        map['genAiScore'],
        pulumi.decodeNumber,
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
      supporteds: pulumi.decodeOptionalInput(
        map['supporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
