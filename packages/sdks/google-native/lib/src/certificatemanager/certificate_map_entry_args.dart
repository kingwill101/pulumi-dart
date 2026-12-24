// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_map_entry_matcher.dart';

/// {@template pulumi_certificatemanager_v1_certificate_map_entry_args_doc}
/// The set of arguments for CertificateMapEntry.
/// {@endtemplate}
/// {@macro pulumi_certificatemanager_v1_certificate_map_entry_args_doc}
class const CertificateMapEntryArgs({
  /// Required. A user-provided name of the certificate map entry.
  required final pulumi.Input<String> certificateMapEntryId,
  required final pulumi.Input<String> certificateMapId,

  /// A set of Certificates defines for the given `hostname`. There can be defined up to four certificates in each Certificate Map Entry. Each certificate must match pattern `projects/*/locations/*/certificates/*`.
  final pulumi.Input<List<String>?>? certificates,

  /// One or more paragraphs of text description of a certificate map entry.
  final pulumi.Input<String?>? description,

  /// A Hostname (FQDN, e.g. `example.com`) or a wildcard hostname expression (`*.example.com`) for a set of hostnames with common suffix. Used as Server Name Indication (SNI) for selecting a proper certificate.
  final pulumi.Input<String?>? hostname,

  /// Set of labels associated with a Certificate Map Entry.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// A predefined matcher for particular cases, other than SNI selection.
  final pulumi.Input<CertificateMapEntryMatcher?>? matcher,

  /// A user-defined name of the Certificate Map Entry. Certificate Map Entry names must be unique globally and match pattern `projects/*/locations/*/certificateMaps/*/certificateMapEntries/*`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateMapEntryId': certificateMapEntryId,
      'certificateMapId': certificateMapId,
      'certificates': ?certificates,
      'description': ?description,
      'hostname': ?hostname,
      'labels': ?labels,
      'location': ?location,
      'matcher':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateMapEntryMatcher,
            String
          >(matcher, (value) => value.wireValue),
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateMapEntryId: pulumi.decodeInput(
        map['certificateMapEntryId'],
        pulumi.decodeString,
      ),
      certificateMapId: pulumi.decodeInput(
        map['certificateMapId'],
        pulumi.decodeString,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      matcher: pulumi.decodeEnumOptionalInput(
        map['matcher'],
        CertificateMapEntryMatcher.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
