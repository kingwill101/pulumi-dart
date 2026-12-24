import 'package:pulumi/pulumi.dart' as pulumi;

import 'accelerator_basic_auth_setting_response.dart';
import 'accelerator_public_setting_response.dart';
import 'accelerator_ssh_setting_response.dart';

class const AcceleratorGitRepositoryResponse({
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
  pulumi.Output<AcceleratorGitRepositoryResponseAuthSettingUnion>
  get authSettingValue =>
      pulumi.decodeUnionInput<AcceleratorGitRepositoryResponseAuthSettingUnion>(
        authSetting,
        AcceleratorGitRepositoryResponseAuthSettingUnion.fromValue,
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
sealed class AcceleratorGitRepositoryResponseAuthSettingUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AcceleratorGitRepositoryResponseAuthSettingUnion item => item,
    AcceleratorBasicAuthSettingResponse item =>
      AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorBasicAuthSettingResponse(
        item,
      ),
    AcceleratorPublicSettingResponse item =>
      AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorPublicSettingResponse(
        item,
      ),
    AcceleratorSshSettingResponse item =>
      AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorSshSettingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AcceleratorGitRepositoryResponseAuthSettingUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AcceleratorGitRepositoryResponseAuthSettingUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'BasicAuth' =>
      AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorBasicAuthSettingResponse(
        AcceleratorBasicAuthSettingResponse.fromMap(map),
      ),
    'Public' =>
      AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorPublicSettingResponse(
        AcceleratorPublicSettingResponse.fromMap(map),
      ),
    'SSH' =>
      AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorSshSettingResponse(
        AcceleratorSshSettingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AcceleratorGitRepositoryResponseAuthSettingUnion discriminator',
    ),
  };
}

final class const AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorBasicAuthSettingResponse(
  final AcceleratorBasicAuthSettingResponse value,
) extends AcceleratorGitRepositoryResponseAuthSettingUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'BasicAuth', ...value.toMap()};
}

final class const AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorPublicSettingResponse(
  final AcceleratorPublicSettingResponse value,
) extends AcceleratorGitRepositoryResponseAuthSettingUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'Public', ...value.toMap()};
}

final class const AcceleratorGitRepositoryResponseAuthSettingUnionAsAcceleratorSshSettingResponse(
  final AcceleratorSshSettingResponse value,
) extends AcceleratorGitRepositoryResponseAuthSettingUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SSH', ...value.toMap()};
}
