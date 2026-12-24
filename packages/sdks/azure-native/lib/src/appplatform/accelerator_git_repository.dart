import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_basic_auth_setting.dart';
import 'accelerator_public_setting.dart';
import 'accelerator_ssh_setting.dart';

class const AcceleratorGitRepository({
  /// Properties of the auth setting payload.
  required final pulumi.Input<dynamic> authSetting,

  /// Git repository branch to be used.
  final pulumi.Input<String?>? branch,

  /// Git repository commit to be used.
  final pulumi.Input<String?>? commit,

  /// Git repository tag to be used.
  final pulumi.Input<String?>? gitTag,

  /// Interval for checking for updates to Git or image repository.
  final pulumi.Input<int?>? intervalInSeconds,

  /// Folder path inside the git repository to consider as the root of the accelerator or fragment.
  final pulumi.Input<String?>? subPath,

  /// Git repository URL for the accelerator.
  required final pulumi.Input<String> url,
}) {
  /// Typed view of [authSetting].
  pulumi.Output<AcceleratorGitRepositoryAuthSettingUnion>
  get authSettingValue =>
      pulumi.decodeUnionInput<AcceleratorGitRepositoryAuthSettingUnion>(
        authSetting,
        AcceleratorGitRepositoryAuthSettingUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authSetting': authSetting,
      'branch': ?branch,
      'commit': ?commit,
      'gitTag': ?gitTag,
      'intervalInSeconds': ?intervalInSeconds,
      'subPath': ?subPath,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authSetting: pulumi.decodeInput(map['authSetting'], (value) => value),
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      commit: pulumi.decodeOptionalInput(map['commit'], pulumi.decodeString),
      gitTag: pulumi.decodeOptionalInput(map['gitTag'], pulumi.decodeString),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      subPath: pulumi.decodeOptionalInput(map['subPath'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class AcceleratorGitRepositoryAuthSettingUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AcceleratorGitRepositoryAuthSettingUnion item => item,
    AcceleratorBasicAuthSetting item =>
      AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorBasicAuthSetting(
        item,
      ),
    AcceleratorPublicSetting item =>
      AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorPublicSetting(item),
    AcceleratorSshSetting item =>
      AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorSshSetting(item),
    Map map => pulumi.decodeObject(
      map,
      AcceleratorGitRepositoryAuthSettingUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AcceleratorGitRepositoryAuthSettingUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'BasicAuth' =>
      AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorBasicAuthSetting(
        AcceleratorBasicAuthSetting.fromMap(map),
      ),
    'Public' =>
      AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorPublicSetting(
        AcceleratorPublicSetting.fromMap(map),
      ),
    'SSH' => AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorSshSetting(
      AcceleratorSshSetting.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AcceleratorGitRepositoryAuthSettingUnion discriminator',
    ),
  };
}

final class const AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorBasicAuthSetting(
  final AcceleratorBasicAuthSetting value,
) extends AcceleratorGitRepositoryAuthSettingUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'BasicAuth', ...value.toMap()};
}

final class const AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorPublicSetting(
  final AcceleratorPublicSetting value,
) extends AcceleratorGitRepositoryAuthSettingUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'Public', ...value.toMap()};
}

final class const AcceleratorGitRepositoryAuthSettingUnionAsAcceleratorSshSetting(
  final AcceleratorSshSetting value,
) extends AcceleratorGitRepositoryAuthSettingUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SSH', ...value.toMap()};
}
