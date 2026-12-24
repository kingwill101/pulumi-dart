// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificateMapEntry.
class const GetCertificateMapEntryResult({
  /// A set of Certificates defines for the given `hostname`. There can be defined up to four certificates in each Certificate Map Entry. Each certificate must match pattern `projects/*/locations/*/certificates/*`.
  final List<String>? certificates,

  /// The creation timestamp of a Certificate Map Entry.
  final String? createTime,

  /// One or more paragraphs of text description of a certificate map entry.
  final String? description,

  /// A Hostname (FQDN, e.g. `example.com`) or a wildcard hostname expression (`*.example.com`) for a set of hostnames with common suffix. Used as Server Name Indication (SNI) for selecting a proper certificate.
  final String? hostname,

  /// Set of labels associated with a Certificate Map Entry.
  final Map<String, String>? labels,

  /// A predefined matcher for particular cases, other than SNI selection.
  final String? matcher,

  /// A user-defined name of the Certificate Map Entry. Certificate Map Entry names must be unique globally and match pattern `projects/*/locations/*/certificateMaps/*/certificateMapEntries/*`.
  final String? name,

  /// A serving state of this Certificate Map Entry.
  final String? state,

  /// The update timestamp of a Certificate Map Entry.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates': ?certificates,
      'createTime': ?createTime,
      'description': ?description,
      'hostname': ?hostname,
      'labels': ?labels,
      'matcher': ?matcher,
      'name': ?name,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeOptional(
        map['certificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      matcher: pulumi.decodeOptional(map['matcher'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
