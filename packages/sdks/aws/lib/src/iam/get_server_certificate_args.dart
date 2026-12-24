// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_get_server_certificate_get_server_certificate_args_doc}
/// Arguments for getServerCertificate.
/// {@endtemplate}
/// {@macro pulumi_iam_get_server_certificate_get_server_certificate_args_doc}
class const GetServerCertificateArgs({
  /// sort results by expiration date. returns the certificate with expiration date in furthest in the future.
  final pulumi.Input<bool?>? latest,

  /// exact name of the cert to lookup
  final pulumi.Input<String?>? name,

  /// prefix of cert to filter by
  final pulumi.Input<String?>? namePrefix,

  /// prefix of path to filter by
  final pulumi.Input<String?>? pathPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latest': ?latest,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'pathPrefix': ?pathPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latest: pulumi.decodeOptionalInput(map['latest'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      pathPrefix: pulumi.decodeOptionalInput(
        map['pathPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
