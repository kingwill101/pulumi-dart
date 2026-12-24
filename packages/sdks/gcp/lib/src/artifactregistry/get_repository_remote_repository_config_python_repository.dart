// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_remote_repository_config_python_repository_custom_repository.dart';

class const GetRepositoryRemoteRepositoryConfigPythonRepository({
  /// [Deprecated, please use commonRepository instead] Settings for a remote repository with a custom uri.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigPythonRepositoryCustomRepository>
  >
  customRepositories,

  /// Address of the remote repository. Possible values: ["PYPI"]
  required final pulumi.Input<String> publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRepositories':
          pulumi.Input.mapInputValue<
            List<
              GetRepositoryRemoteRepositoryConfigPythonRepositoryCustomRepository
            >,
            List<Map<String, dynamic>>
          >(
            customRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigPythonRepositoryCustomRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicRepository': publicRepository,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRepositories: pulumi.decodeInput(
        map['customRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigPythonRepositoryCustomRepository
              .fromMap,
        ),
      ),
      publicRepository: pulumi.decodeInput(
        map['publicRepository'],
        pulumi.decodeString,
      ),
    );
  }
}
