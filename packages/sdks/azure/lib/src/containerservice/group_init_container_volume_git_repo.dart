// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupInitContainerVolumeGitRepo({
  /// Specifies the directory into which the repository should be cloned. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? directory,

  /// Specifies the commit hash of the revision to be cloned. If unspecified, the HEAD revision is cloned. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? revision,

  /// Specifies the Git repository to be cloned. Changing this forces a new resource to be created.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directory': ?directory,
      'revision': ?revision,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directory: pulumi.decodeOptionalInput(
        map['directory'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
