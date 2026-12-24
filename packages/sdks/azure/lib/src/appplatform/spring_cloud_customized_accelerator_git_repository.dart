// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_customized_accelerator_git_repository_basic_auth.dart';
import 'spring_cloud_customized_accelerator_git_repository_ssh_auth.dart';

class const SpringCloudCustomizedAcceleratorGitRepository({
  /// A `basicAuth` block as defined below. Conflicts with `git_repository[0].ssh_auth`. Changing this forces a new Spring Cloud Customized Accelerator to be created.
  final pulumi.Input<SpringCloudCustomizedAcceleratorGitRepositoryBasicAuth?>?
  basicAuth,

  /// Specifies the Git repository branch to be used.
  final pulumi.Input<String?>? branch,

  /// Specifies the ID of the CA Spring Cloud Certificate for https URL of Git repository.
  final pulumi.Input<String?>? caCertificateId,

  /// Specifies the Git repository commit to be used.
  final pulumi.Input<String?>? commit,

  /// Specifies the Git repository tag to be used.
  final pulumi.Input<String?>? gitTag,

  /// Specifies the interval for checking for updates to Git or image repository. It should be greater than 10.
  final pulumi.Input<int?>? intervalInSeconds,

  /// Specifies the path under the git repository to be treated as the root directory of the accelerator or the fragment (depending on `acceleratorType`).
  final pulumi.Input<String?>? path,

  /// A `sshAuth` block as defined below. Conflicts with `git_repository[0].basic_auth`. Changing this forces a new Spring Cloud Customized Accelerator to be created.
  final pulumi.Input<SpringCloudCustomizedAcceleratorGitRepositorySshAuth?>?
  sshAuth,

  /// Specifies Git repository URL for the accelerator.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuth':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudCustomizedAcceleratorGitRepositoryBasicAuth,
            Map<String, dynamic>
          >(basicAuth, (value) => value.toMap()),
      'branch': ?branch,
      'caCertificateId': ?caCertificateId,
      'commit': ?commit,
      'gitTag': ?gitTag,
      'intervalInSeconds': ?intervalInSeconds,
      'path': ?path,
      'sshAuth':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudCustomizedAcceleratorGitRepositorySshAuth,
            Map<String, dynamic>
          >(sshAuth, (value) => value.toMap()),
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuth: pulumi.decodeOptionalObjectInput(
        map['basicAuth'],
        SpringCloudCustomizedAcceleratorGitRepositoryBasicAuth.fromMap,
      ),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      caCertificateId: pulumi.decodeOptionalInput(
        map['caCertificateId'],
        pulumi.decodeString,
      ),
      commit: pulumi.decodeOptionalInput(map['commit'], pulumi.decodeString),
      gitTag: pulumi.decodeOptionalInput(map['gitTag'], pulumi.decodeString),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      sshAuth: pulumi.decodeOptionalObjectInput(
        map['sshAuth'],
        SpringCloudCustomizedAcceleratorGitRepositorySshAuth.fromMap,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
