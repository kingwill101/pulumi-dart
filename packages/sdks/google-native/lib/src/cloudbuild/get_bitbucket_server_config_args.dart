// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbuild_v1_get_bitbucket_server_config_args_doc}
/// Arguments for getBitbucketServerConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v1_get_bitbucket_server_config_args_doc}
class const GetBitbucketServerConfigArgs({
  required final pulumi.Input<String> bitbucketServerConfigId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitbucketServerConfigId': bitbucketServerConfigId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitbucketServerConfigId: pulumi.decodeInput(
        map['bitbucketServerConfigId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
