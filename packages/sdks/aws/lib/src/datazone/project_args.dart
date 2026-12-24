// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_timeouts.dart';

/// {@template pulumi_datazone_project_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_datazone_project_project_args_doc}
class const ProjectArgs({
  /// Description of project.
  final pulumi.Input<String?>? description,

  /// Identifier of domain which the project is part of. Must follow the regex of `^dzd[-_][a-zA-Z0-9_-]{1,36}$`.
  required final pulumi.Input<String> domainIdentifier,

  /// List of glossary terms that can be used in the project. The list cannot be empty or include over 20 values. Each value must follow the regex of `[a-zA-Z0-9_-]{1,36}$`.
  final pulumi.Input<List<String>?>? glossaryTerms,

  /// Name of the project. Must follow the regex of `^[\w -]+$`. and have a length of at most 64.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Optional flag to delete all child entities within the project.
  final pulumi.Input<bool?>? skipDeletionCheck,
  final pulumi.Input<ProjectTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'domainIdentifier': domainIdentifier,
      'glossaryTerms': ?glossaryTerms,
      'name': ?name,
      'region': ?region,
      'skipDeletionCheck': ?skipDeletionCheck,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      glossaryTerms: pulumi.decodeOptionalInput(
        map['glossaryTerms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDeletionCheck: pulumi.decodeOptionalInput(
        map['skipDeletionCheck'],
        pulumi.decodeBool,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ProjectTimeouts.fromMap,
      ),
    );
  }
}
