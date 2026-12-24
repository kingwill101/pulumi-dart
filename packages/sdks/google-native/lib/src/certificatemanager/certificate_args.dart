// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_scope.dart';
import 'managed_certificate.dart';
import 'self_managed_certificate.dart';

/// {@template pulumi_certificatemanager_v1_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_certificatemanager_v1_certificate_args_doc}
class const CertificateArgs({
  /// Required. A user-provided name of the certificate.
  required final pulumi.Input<String> certificateId,

  /// One or more paragraphs of text description of a certificate.
  final pulumi.Input<String?>? description,

  /// Set of labels associated with a Certificate.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// If set, contains configuration and state of a managed certificate.
  final pulumi.Input<ManagedCertificate?>? managed,

  /// A user-defined name of the certificate. Certificate names must be unique globally and match pattern `projects/*/locations/*/certificates/*`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Immutable. The scope of the certificate.
  final pulumi.Input<CertificateScope?>? scope,

  /// If set, defines data of a self-managed certificate.
  final pulumi.Input<SelfManagedCertificate?>? selfManaged,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': certificateId,
      'description': ?description,
      'labels': ?labels,
      'location': ?location,
      'managed':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedCertificate,
            Map<String, dynamic>
          >(managed, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'scope': ?pulumi.Input.mapOptionalInputValue<CertificateScope, String>(
        scope,
        (value) => value.wireValue,
      ),
      'selfManaged':
          ?pulumi.Input.mapOptionalInputValue<
            SelfManagedCertificate,
            Map<String, dynamic>
          >(selfManaged, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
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
      managed: pulumi.decodeOptionalObjectInput(
        map['managed'],
        ManagedCertificate.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scope: pulumi.decodeEnumOptionalInput(
        map['scope'],
        CertificateScope.fromValue,
      ),
      selfManaged: pulumi.decodeOptionalObjectInput(
        map['selfManaged'],
        SelfManagedCertificate.fromMap,
      ),
    );
  }
}
