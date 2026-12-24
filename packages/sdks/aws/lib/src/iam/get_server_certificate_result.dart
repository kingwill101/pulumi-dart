// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServerCertificate.
class const GetServerCertificateResult({
  /// is set to the ARN of the IAM Server Certificate
  final String? arn,

  /// is the public key certificate (PEM-encoded). This is useful when [configuring back-end instance authentication](http://docs.aws.amazon.com/elasticloadbalancing/latest/classic/elb-create-https-ssl-load-balancer.html) policy for load balancer
  final String? certificateBody,

  /// is the public key certificate chain (PEM-encoded) if exists, empty otherwise
  final String? certificateChain,

  /// is set to the expiration date of the IAM Server Certificate
  final String? expirationDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? latest,
  final String? name,
  final String? namePrefix,

  /// is set to the path of the IAM Server Certificate
  final String? path,
  final String? pathPrefix,

  /// is the date when the server certificate was uploaded
  final String? uploadDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificateBody': ?certificateBody,
      'certificateChain': ?certificateChain,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'latest': ?latest,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'path': ?path,
      'pathPrefix': ?pathPrefix,
      'uploadDate': ?uploadDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificateBody: pulumi.decodeOptional(
        map['certificateBody'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptional(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latest: pulumi.decodeOptional(map['latest'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      pathPrefix: pulumi.decodeOptional(map['pathPrefix'], pulumi.decodeString),
      uploadDate: pulumi.decodeOptional(map['uploadDate'], pulumi.decodeString),
    );
  }
}
