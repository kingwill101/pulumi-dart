// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustResourceLibraryApplicationsResult({
  /// Confidence score for the application. Returns -1 when no score is available.
  required final pulumi.Input<double> applicationConfidenceScore,

  /// Returns the score composition breakdown for the application.
  required final pulumi.Input<String> applicationScoreComposition,

  /// Returns the application source.
  required final pulumi.Input<String> applicationSource,

  /// Returns the application type.
  required final pulumi.Input<String> applicationType,

  /// Returns the application type description.
  required final pulumi.Input<String> applicationTypeDescription,

  /// Numeric identifier for an application category.
  required final pulumi.Input<int> categoryId,

  /// Returns the application creation time.
  required final pulumi.Input<String> createdAt,

  /// GenAI score for the application. Returns -1 when no score is available.
  required final pulumi.Input<double> genAiScore,

  /// Hostnames matched by the application.
  required final pulumi.Input<List<String>> hostnames,

  /// Human-readable identifier for the application.
  required final pulumi.Input<String> humanId,

  /// Numeric identifier for the application.
  required final pulumi.Input<int> id,

  /// IP subnets for this application. Custom application create and update requests accept IPv4 prefix lengths /8 through /32 and IPv6 prefix lengths /32 through /128.
  required final pulumi.Input<List<String>> ipSubnets,

  /// Application name.
  required final pulumi.Input<String> name,

  /// Ports matched by the application, in `protocol/port` or inclusive `protocol/start-end` format (for example, `tcp/443` or `udp/10000-20000`). TCP and UDP ports must be between 0 and 65535.
  required final pulumi.Input<List<String>> portProtocols,

  /// The account-specific Gateway review status. Applications with no assigned review status are returned as `unreviewed`.
  /// Available values: "approved", "unapproved", "inReview", "unreviewed".
  required final pulumi.Input<String> reviewStatus,

  /// Support domains matched by the application.
  required final pulumi.Input<List<String>> supportDomains,

  /// Cloudflare products that support this application.
  required final pulumi.Input<List<String>> supporteds,

  /// Returns the application update time.
  required final pulumi.Input<String> updatedAt,

  /// Returns the application version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationConfidenceScore': applicationConfidenceScore,
      'applicationScoreComposition': applicationScoreComposition,
      'applicationSource': applicationSource,
      'applicationType': applicationType,
      'applicationTypeDescription': applicationTypeDescription,
      'categoryId': categoryId,
      'createdAt': createdAt,
      'genAiScore': genAiScore,
      'hostnames': hostnames,
      'humanId': humanId,
      'id': id,
      'ipSubnets': ipSubnets,
      'name': name,
      'portProtocols': portProtocols,
      'reviewStatus': reviewStatus,
      'supportDomains': supportDomains,
      'supporteds': supporteds,
      'updatedAt': updatedAt,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationConfidenceScore: pulumi.decodeInput(
        map['applicationConfidenceScore'],
        pulumi.decodeNumber,
      ),
      applicationScoreComposition: pulumi.decodeInput(
        map['applicationScoreComposition'],
        pulumi.decodeString,
      ),
      applicationSource: pulumi.decodeInput(
        map['applicationSource'],
        pulumi.decodeString,
      ),
      applicationType: pulumi.decodeInput(
        map['applicationType'],
        pulumi.decodeString,
      ),
      applicationTypeDescription: pulumi.decodeInput(
        map['applicationTypeDescription'],
        pulumi.decodeString,
      ),
      categoryId: pulumi.decodeInput(map['categoryId'], pulumi.decodeInt),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      genAiScore: pulumi.decodeInput(map['genAiScore'], pulumi.decodeNumber),
      hostnames: pulumi.decodeInput(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      humanId: pulumi.decodeInput(map['humanId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      ipSubnets: pulumi.decodeInput(
        map['ipSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      portProtocols: pulumi.decodeInput(
        map['portProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reviewStatus: pulumi.decodeInput(
        map['reviewStatus'],
        pulumi.decodeString,
      ),
      supportDomains: pulumi.decodeInput(
        map['supportDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supporteds: pulumi.decodeInput(
        map['supporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
