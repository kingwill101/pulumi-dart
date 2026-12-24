// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_response.dart';

/// Definition of awsIamServerCertificate
class const AwsIamServerCertificatePropertiesResponse({
  /// Amazon Resource Name (ARN) of the server certificate
  final pulumi.Input<String?>? arn,

  /// Property certificateBody
  final pulumi.Input<String?>? certificateBody,

  /// Property certificateChain
  final pulumi.Input<String?>? certificateChain,

  /// Property path
  final pulumi.Input<String?>? path,

  /// Property privateKey
  final pulumi.Input<String?>? privateKey,

  /// Property serverCertificateName
  final pulumi.Input<String?>? serverCertificateName,

  /// Property tags
  final pulumi.Input<List<TagResponse>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificateBody': ?certificateBody,
      'certificateChain': ?certificateChain,
      'path': ?path,
      'privateKey': ?privateKey,
      'serverCertificateName': ?serverCertificateName,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      certificateBody: pulumi.decodeOptionalInput(
        map['certificateBody'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptionalInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      serverCertificateName: pulumi.decodeOptionalInput(
        map['serverCertificateName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
    );
  }
}
